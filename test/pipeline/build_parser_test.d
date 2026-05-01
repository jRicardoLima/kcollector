module test.pipeline.build_parser_test;
import kcollector.pipeline.build_parses : BuildParses;
import kcollector.core.types;
import kcollector.parsers.jsonlog : JsonLogParser;
import kcollector.parsers.opentelemetry : OpenTelemetry;
import kcollector.parsers.prometheus : Prometheus;
import kcollector.exceptions.build_parses_exception : BuildParsesException;
import std.exception : assertThrown;


unittest
{
   Config conf;
   conf.parserType = "auto";

   auto build = new BuildParses(conf);
   auto parsers = build.builder();

   assert(parsers.length == 3, "Deveria retornar 3 parsers no modo auto");
   assert(cast(OpenTelemetry) parsers[0] !is null, "O primeiro parser deveria ser OpenTelemetry");
   assert(cast(JsonLogParser) parsers[1] !is null, "O segundo parser deveria ser JsonLogParser");
   assert(cast(Prometheus) parsers[2] !is null, "O terceiro parser deveria ser Prometheus");     
}

unittest
{
   Config conf;
   conf.parserType = "jsonlog";

   auto build = new BuildParses(conf);
   auto parsers = build.builder();

   assert(parsers.length == 1, "Deveria retornar apenas 1 parser");
   assert(cast(JsonLogParser) parsers[0] !is null, "O parser deveria ser JsonLogParser");
}

unittest
{
    Config conf;
    conf.parserType = "opentelemetry";

    auto build = new BuildParses(conf);
    auto parsers = build.builder();

    assert(parsers.length == 1, "Deveria retornar apenas 1 parser");
    assert(cast(OpenTelemetry) parsers[0] !is null, "O parser deveria ser OpenTelemetry");
}

unittest
{
    Config conf;
    conf.parserType = "prometheus";

    auto build = new BuildParses(conf);
    auto parsers = build.builder();

    assert(parsers.length == 1, "Deveria retornar apenas 1 parser");
    assert(cast(Prometheus) parsers[0] !is null, "O parser deveria ser Prometheus");
}

unittest
{
    Config conf;
    conf.parserType = "xml";

    auto build = new BuildParses(conf);

    assertThrown!BuildParsesException(build.builder());
}