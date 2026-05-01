module kcollector.pipeline.parser;

import kcollector.core.types;


interface LogParser 
{
    public pure bool canParse(string line) @safe;
    public LogEvent parse(string line) @safe;
}