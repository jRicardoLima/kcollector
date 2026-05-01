module test.collector.manager_collector_test;
import std.exception : assertThrown;
import kcollector.exceptions.parse_not_found : ParseNotFoundException;
import kcollector.core.types;
import kcollector.collector.manager_collector : Collector;
import kcollector.parsers.jsonlog;
import kcollector.pipeline.parser;
import std.exception : collectException;
import std.uuid;

unittest
{
    LogParser[] mockLogsParsers = [new JsonLogParser()];
    string mockLog = `{"message":"pod started","level":"info","dateTime":"2025-01-01 12:00:00"}`;

    Collector collector = new Collector(mockLogsParsers);

    LogEvent event = collector.processLine(mockLog);

    auto isUUID = collectException!UUIDParsingException(UUID(event.id));

    assert(event.message == "pod started", "O message dever ser igual a 'pod started'");
    assert(event.level == LogLevel.info, "O level deve ser igual a info");
    assert(isUUID is null, "O id não pode ser nulo" );

}

unittest
{
    LogParser[] mockLogsParsers = [new JsonLogParser()];
    string mockLog = "plain text long line";

    Collector collector = new Collector(mockLogsParsers);

    assertThrown!ParseNotFoundException(
        collector.processLine(mockLog)
    );
}