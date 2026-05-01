module test.parsers.opentelemetry_test;
import kcollector.parsers.opentelemetry;
import kcollector.core.types;
import kcollector.util.serde;
import std.stdio : writeln;

unittest
{
    string testJson = `{"timestamp": 1713700000000000000,"severitynumber": 10,"body": "OpenTelemetry log message","traceid": "5B8EFFF798038103D269B633813FC60C","spanid": "EEE19B7EC3C1B174"}`;

    auto parser = new OpenTelemetry();

    assert(parser.canParse(testJson), "Teste Log Can Parse: O Teste deveria retornar verdadeiro");
}

unittest
{
    string testJson = `{"Timestamp": 1713700000000000000,"SeverityNumber": 10,"Body": "OpenTelemetry log message","TraceId": "5B8EFFF798038103D269B633813FC60C","SpanId": "EEE19B7EC3C1B174"}`;

    auto parser = new OpenTelemetry();

    assert(parser.canParse(testJson), "Teste Log Can Parse Maiusculo: O Teste deveria retornar verdadeiro");
}

unittest
{
    string testJson = `{"Timestamp": 1713700000000000000,"SeverityNumber": 10,"Body": "OpenTelemetry log message","TraceId": "5B8EFFF798038103D269B633813FC60C","SpanId": "EEE19B7EC3C1B174"}`;

    auto parser = new OpenTelemetry();

    auto event = parser.parse(testJson);

    assert(event.message == "OpenTelemetry log message", "Teste Log Simples: O message deveria ser igual 'OpenTelemetry log message' mas é: "~event.message);
    assert(event.level == LogLevel.info, "Test Log Simples: O level deveria ser 'info'");

}

unittest
{
    string testJson = `{"Timestamp": 1713700000000000000,"ObservedTimestamp": 1776751901000000000,"SeverityNumber": 10,"Body": "OpenTelemetry log message","TraceId": "5B8EFFF798038103D269B633813FC60C","SpanId": "EEE19B7EC3C1B174"}`;

    auto parser = new OpenTelemetry();

    auto event = parser.parse(testJson);


    assert(event.timestampUnixMs.timestampToYmdHms() == "2026-04-21 06:11:41", "Teste Log Simples: O Timestamp deveria ser '2026-04-21 06:11:41' mas é : "~event.timestampUnixMs.timestampToYmdHms());
    assert(event.level == LogLevel.info, "Test Log Simples: O level deveria ser 'info'");

}