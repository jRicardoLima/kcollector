module kcollector.collector.ingestion;
import kcollector.collector.manager_collector : Collector;


interface IngestionStrategy 
{
    void run(Collector collector) @safe;
}