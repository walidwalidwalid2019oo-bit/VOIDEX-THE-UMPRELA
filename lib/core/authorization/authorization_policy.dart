/// Small, dependency-free authorization decision model for VOIDEX modules.
///
/// This is a local policy primitive for deterministic tests and UI prototypes.
/// It is NOT authentication, durable permission storage, or server-side
/// enforcement. Sensitive operations must be re-authorized by a trusted
/// backend before they are executed.
enum AuthorizationReason {
  granted,
  noMatchingGrant,
  revoked,
  expired,
}

class AuthorizationRequest {
  const AuthorizationRequest({
    required this.moduleId,
    required this.capability,
    required this.requestedAt,
    this.resourceId,
  });

  /// The module requesting access. Grants never transfer between modules.
  final String moduleId;
  final String capability;

  /// Optional stable identifier of the exact resource being accessed.
  final String? resourceId;
  final DateTime requestedAt;
}

class CapabilityGrant {
  const CapabilityGrant({
    required this.moduleId,
    required this.capability,
    this.resourceId,
    this.expiresAt,
    this.isRevoked = false,
  });

  /// A grant belongs to exactly one module identity.
  final String moduleId;
  final String capability;
  final String? resourceId;
  final DateTime? expiresAt;
  final bool isRevoked;
}

class AuthorizationDecision {
  const AuthorizationDecision._({
    required this.allowed,
    required this.reason,
  });

  const AuthorizationDecision.allowed()
      : this._(allowed: true, reason: AuthorizationReason.granted);

  const AuthorizationDecision.denied(AuthorizationReason reason)
      : this._(allowed: false, reason: reason);

  final bool allowed;
  final AuthorizationReason reason;
}

/// Evaluates explicit grants using exact module, capability and resource scope.
///
/// No role inheritance, wildcard resource access, or implicit assistant
/// inheritance is supported. A missing match is always denied.
class AuthorizationPolicy {
  const AuthorizationPolicy();

  AuthorizationDecision evaluate({
    required AuthorizationRequest request,
    required Iterable<CapabilityGrant> grants,
  }) {
    final matching = grants
        .where(
          (grant) =>
              grant.moduleId == request.moduleId &&
              grant.capability == request.capability &&
              grant.resourceId == request.resourceId,
        )
        .toList(growable: false);

    if (matching.isEmpty) {
      return const AuthorizationDecision.denied(
        AuthorizationReason.noMatchingGrant,
      );
    }

    final hasActiveGrant = matching.any(
      (grant) =>
          !grant.isRevoked &&
          (grant.expiresAt == null ||
              request.requestedAt.isBefore(grant.expiresAt!)),
    );

    if (hasActiveGrant) {
      return const AuthorizationDecision.allowed();
    }

    if (matching.every((grant) => grant.isRevoked)) {
      return const AuthorizationDecision.denied(AuthorizationReason.revoked);
    }

    return const AuthorizationDecision.denied(AuthorizationReason.expired);
  }
}
