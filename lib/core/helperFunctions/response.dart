enum ResponseStatus {
  synced, // Successfully updated in API & local DB (1)
  savedLocally, // Failed in API but saved locally (2)
  failed, // Failed to update both API & local DB (3)
  noAction, // Failed to update both API & local DB (3)
}

class ResponseResult {
  final ResponseStatus status;
  final String message;

  ResponseResult(this.status, this.message);
}
