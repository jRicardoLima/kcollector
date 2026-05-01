module test.config.loader_test;
import kcollector.config.loader;
import std.path : buildNormalizedPath, dirName;
import std.process : environment;

import std.stdio : writeln;

unittest
{
    string currentFile = __FILE__;
    string currentDir = dirName(currentFile);


    LoaderConfig loadConf = new LoaderConfig(buildNormalizedPath(currentDir,"../../.env"));

    auto config = loadConf.loadWithConfig();
    //writeln(loadConf.load());

    assert(config.parserType == "auto", "O parserType deveria ser igual a 'auto' ");
    assert(config.sinkType == "stdout", "O sinkType deveria ser igual a 'stdout'");
    assert(config.tcpHost == "0.0.0.0","O tcpHost deveria ser igual a '0.0.0.0' ");
    assert(config.tcpPort == 8080,"O tcpPort deveria ser igual a '8080' ");
}


unittest
{
    string currentFile = __FILE__;
    string currentDir = dirName(currentFile);


    LoaderConfig loadConf = new LoaderConfig(buildNormalizedPath(currentDir,"../../.env"));


    loadConf.load();

    assert(environment.get("PARSER_TYPE") == "auto", "O PARSER_TYPE deveria ser igual a 'auto' ");
    assert(environment.get("SINK_TYPE") == "stdout", "O SINK_TYPE deveria ser igual a 'stdout'");
    assert(environment.get("TCP_HOST") == "0.0.0.0","O TCP_HOST deveria ser igual a '0.0.0.0' ");
    assert(environment.get("TCP_PORT") == "8080","O TCP_PORT deveria ser igual a '8080' ");
}