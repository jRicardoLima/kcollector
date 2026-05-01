module test.parsers.prometheus_test;
import kcollector.parsers.prometheus;
import kcollector.core.types;
import std.algorithm : startsWith;

unittest
{
    auto parser = new Prometheus();

    auto event1 = parser.parse(`# HELP http_requests_total Total HTTP requests`);
    assert(event1.source == "prometheus");
    assert(event1.message.startsWith("# HELP"));
    assert(event1.level == LogLevel.info);

    auto event2 = parser.parse(`http_requests_total{method="post"} 1027`);
    assert(event2.source == "prometheus");
    assert(event2.message.startsWith("http_requests_total"));
    assert(event2.level == LogLevel.info);
}