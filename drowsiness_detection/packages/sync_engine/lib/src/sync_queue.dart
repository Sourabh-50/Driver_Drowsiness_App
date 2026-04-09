import 'package:hive/hive.dart';

part 'sync_queue.g.dart';

/// Types of sync operations
enum SyncOperation {
  create,
  update,
  delete,
}

/// Item in the sync queue
@HiveType(typeId: 0)
class SyncQueueItem {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String collection;

  @HiveField(2)
  final String documentId;

  @HiveField(3)
  final SyncOperation operation;

  @HiveField(4)
  final Map<String, dynamic> data;

  @HiveField(5)
  final DateTime createdAt;

  @HiveField(6)
  final int retryCount;

  SyncQueueItem({
    required this.id,
    required this.collection,
    required this.documentId,
    required this.operation,
    required this.data,
    required this.createdAt,
    this.retryCount = 0,
  });

  SyncQueueItem copyWith({
    String? id,
    String? collection,
    String? documentId,
    SyncOperation? operation,
    Map<String, dynamic>? data,
    DateTime? createdAt,
    int? retryCount,
  }) {
    return SyncQueueItem(
      id: id ?? this.id,
      collection: collection ?? this.collection,
      documentId: documentId ?? this.documentId,
      operation: operation ?? this.operation,
      data: data ?? this.data,
      createdAt: createdAt ?? this.createdAt,
      retryCount: retryCount ?? this.retryCount,
    );
  }
}
