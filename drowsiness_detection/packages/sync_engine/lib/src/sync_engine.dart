import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:hive/hive.dart';

import 'sync_queue.dart';

/// Offline-first sync engine
/// Queues events when offline, syncs when connection restored
class SyncEngine {
  final Box<SyncQueueItem> _queue;
  final Future<void> Function(SyncQueueItem item) _syncFunction;
  
  StreamSubscription? _connectivitySubscription;
  bool _isSyncing = false;

  SyncEngine({
    required Box<SyncQueueItem> queue,
    required Future<void> Function(SyncQueueItem item) syncFunction,
  })  : _queue = queue,
        _syncFunction = syncFunction;

  /// Initialize and start listening for connectivity
  Future<void> initialize() async {
    _connectivitySubscription = Connectivity()
        .onConnectivityChanged
        .listen(_onConnectivityChanged);

    // Check initial connectivity
    final result = await Connectivity().checkConnectivity();
    if (result != ConnectivityResult.none) {
      await _processPendingItems();
    }
  }

  /// Add item to sync queue
  Future<void> enqueue(SyncQueueItem item) async {
    await _queue.add(item);
    
    // Try to sync immediately if online
    final connectivity = await Connectivity().checkConnectivity();
    if (connectivity != ConnectivityResult.none) {
      await _processPendingItems();
    }
  }

  /// Get pending items count
  int get pendingCount => _queue.length;

  /// Check if there are pending items
  bool get hasPendingItems => _queue.isNotEmpty;

  void _onConnectivityChanged(ConnectivityResult result) {
    if (result != ConnectivityResult.none) {
      _processPendingItems();
    }
  }

  Future<void> _processPendingItems() async {
    if (_isSyncing || _queue.isEmpty) return;
    
    _isSyncing = true;

    try {
      while (_queue.isNotEmpty) {
        final item = _queue.getAt(0);
        if (item == null) break;

        try {
          await _syncFunction(item);
          await _queue.deleteAt(0);
        } catch (e) {
          // If sync fails, increment retry count
          if (item.retryCount < 3) {
            final updatedItem = item.copyWith(
              retryCount: item.retryCount + 1,
            );
            await _queue.putAt(0, updatedItem);
          } else {
            // Max retries reached, remove item
            await _queue.deleteAt(0);
          }
          
          // Wait before retry
          await Future.delayed(
            Duration(seconds: item.retryCount * 5),
          );
        }
      }
    } finally {
      _isSyncing = false;
    }
  }

  /// Force sync attempt
  Future<void> forceSync() async {
    await _processPendingItems();
  }

  /// Dispose resources
  void dispose() {
    _connectivitySubscription?.cancel();
  }
}
