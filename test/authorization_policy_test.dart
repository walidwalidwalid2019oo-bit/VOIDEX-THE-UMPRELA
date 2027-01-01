import 'package:flutter_test/flutter_test.dart';
import 'package:voidex_umbrella/core/authorization/authorization_policy.dart';

void main() {
  const policy = AuthorizationPolicy();
  final now = DateTime.utc(2027, 1, 1, 12);

  AuthorizationRequest request({
    String moduleId = 'pickel',
    String capability = 'vault.read',
    String? resourceId = 'vault-item-1',
  }) {
    return AuthorizationRequest(
      moduleId: moduleId,
      capability: capability,
      resourceId: resourceId,
      requestedAt: now,
    );
  }

  test('denies by default when no explicit grant matches', () {
    final decision = policy.evaluate(request: request(), grants: const []);

    expect(decision.allowed, isFalse);
    expect(decision.reason, AuthorizationReason.noMatchingGrant);
  });

  test('allows an exact active module, capability and resource grant', () {
    final decision = policy.evaluate(
      request: request(),
      grants: const [
        CapabilityGrant(
          moduleId: 'pickel',
          capability: 'vault.read',
          resourceId: 'vault-item-1',
        ),
      ],
    );

    expect(decision.allowed, isTrue);
    expect(decision.reason, AuthorizationReason.granted);
  });

  test('does not transfer a grant between PICKEL, VEXA and GAIA', () {
    final decision = policy.evaluate(
      request: request(moduleId: 'vexa'),
      grants: const [
        CapabilityGrant(
          moduleId: 'pickel',
          capability: 'vault.read',
          resourceId: 'vault-item-1',
        ),
      ],
    );

    expect(decision.allowed, isFalse);
    expect(decision.reason, AuthorizationReason.noMatchingGrant);
  });

  test('denies a grant for a different resource', () {
    final decision = policy.evaluate(
      request: request(),
      grants: const [
        CapabilityGrant(
          moduleId: 'pickel',
          capability: 'vault.read',
          resourceId: 'vault-item-2',
        ),
      ],
    );

    expect(decision.allowed, isFalse);
  });

  test('denies revoked grants', () {
    final decision = policy.evaluate(
      request: request(),
      grants: const [
        CapabilityGrant(
          moduleId: 'pickel',
          capability: 'vault.read',
          resourceId: 'vault-item-1',
          isRevoked: true,
        ),
      ],
    );

    expect(decision.allowed, isFalse);
    expect(decision.reason, AuthorizationReason.revoked);
  });

  test('denies a grant at its expiry boundary', () {
    final decision = policy.evaluate(
      request: request(),
      grants: [
        CapabilityGrant(
          moduleId: 'pickel',
          capability: 'vault.read',
          resourceId: 'vault-item-1',
          expiresAt: now,
        ),
      ],
    );

    expect(decision.allowed, isFalse);
    expect(decision.reason, AuthorizationReason.expired);
  });

  test('allows an unexpired grant', () {
    final decision = policy.evaluate(
      request: request(),
      grants: [
        CapabilityGrant(
          moduleId: 'pickel',
          capability: 'vault.read',
          resourceId: 'vault-item-1',
          expiresAt: now.add(const Duration(minutes: 1)),
        ),
      ],
    );

    expect(decision.allowed, isTrue);
  });

  test('requires an exact null resource scope for unscoped requests', () {
    final decision = policy.evaluate(
      request: request(resourceId: null),
      grants: const [
        CapabilityGrant(
          moduleId: 'pickel',
          capability: 'vault.read',
          resourceId: 'vault-item-1',
        ),
      ],
    );

    expect(decision.allowed, isFalse);
  });
}
