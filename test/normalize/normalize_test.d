import kcollector.parsers.jsonlog;
import kcollector.core.types;
import kcollector.util.serde;
import kcollector.pipeline.normalize;
import std.exception: collectException;
import std.uuid;

unittest
{
   //Arrange
   auto parser = new JsonLogParser();
    

   //Act
   auto event = parser.parse(`{"level":"info","dateTime":"2025-01-01 12:00:00"}`);

   LogEvent logEvent = normalize(event);

   assert(logEvent.message == "unknown", "O campo message dever ser igual a 'unknown'");
}

unittest
{
    //Arrange
   auto parser = new JsonLogParser();
    

   //Act
   auto event = parser.parse(`{"message":"pod created","level":"info","dateTime":"2025-01-01 12:00:00"}`);

   LogEvent logEvent = normalize(event);

   auto isUuid = collectException!UUIDParsingException(UUID(logEvent.id));

   assert(isUuid is null, "O campo id não pode ser nulo ");
}

