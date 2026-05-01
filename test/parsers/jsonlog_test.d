import kcollector.parsers.jsonlog;
import kcollector.core.types;
import kcollector.util.serde;

unittest
{
    //Arrange
    auto parser = new JsonLogParser();

   //Act
   auto event = parser.parse(`{"message":"pod started","level":"info","dateTime":"2025-01-01 12:00:00"}`);

   assert(event.message == "pod started","JsonLogParser: message deveria ser 'pod started'");
   assert(event.level == LogLevel.info,"JsonLogParser: Level deveria ser info");
   assert(event.source == "json","JsonLogParser: Source deveria ser 'json' ");
   assert(event.raw == `{"message":"pod started","level":"info","dateTime":"2025-01-01 12:00:00"}`,"JsonLogParser: Raw deveria ser o JSON"); 
}

unittest
{
    //Arrange
    auto parser = new JsonLogParser();

    //Act
    auto event = parser.parse(`{"message":"pod started","level":"WARN","dateTime":"2025-01-01 12:00:00"}`);

    assert(event.message == "pod started","JsonLogParser: message deveria ser 'pod started'");
    assert(event.level == LogLevel.warn,"JsonLogParser: Level deveria ser warn");
}

unittest
{
     //Arrange
    auto parser = new JsonLogParser();

    //Act
    auto event = parser.parse(`{"message":"pod started","level":"PPPPP","dateTime":"2025-01-01 12:00:00"}`);

    assert(event.message == "pod started","JsonLogParser: message deveria ser 'pod started'");
    assert(event.level == LogLevel.info, "JsonLogParser: Level deveria ser info");
}

unittest
{
    //Arrange
    auto parser = new JsonLogParser();

    //Act
    auto event = parser.parse(`{"message":"pod started","level":"PPPPP","dateTime":"2025-01-01 12:00:00"}`);


    assert(event.timestampUnixMs.timestampToYmdHms() == "2025-01-01 12:00:00", "JsonLogParser: O TimestampUnixMes deveria ser igual a 2025-01-01 12:00:00");
}

unittest
{
    //Arrange
    auto parser = new JsonLogParser();

    //Act
    auto event = parser.parse(`{"level":"PPPPP","dateTime":"2025-01-01 12:00:00"}`);


    assert(event.message == "", "JsonLogParser: O Message deve ser vazio");
}