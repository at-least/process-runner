public import Testing

/// For what throws in a test that runs in a process of its own (`processExitsWith:`): an error that such a test lets out ends that
/// process by a trap, and of the error nothing is said anywhere. It is recorded as an issue at `sourceLocation`, which a call leaves as
/// it is: in the body of an `#expect(processExitsWith:)` it is the line of that `#expect`. In a target of its own, as the test
/// program, which has no Testing, is linked with SharedByTheTests.
public func sayingWhatIsThrown<Made>(
  sourceLocation: SourceLocation = #_sourceLocation, in work: () throws -> Made
) throws -> Made {
  do { return try work() } catch {
    Issue.record(error, sourceLocation: sourceLocation)
    throw error
  }
}
