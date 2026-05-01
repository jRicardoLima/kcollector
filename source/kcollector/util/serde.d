module kcollector.util.serde;

import kcollector.core.types;
import std.datetime.systime;
import std.string : split, indexOf;
import std.conv : to;
import std.format : format;
import std.datetime.date : DateTime;
import std.datetime.timezone : UTC;
import std.format : format;

pure LogLevel parseLevel(string line) @safe
{
    switch(line) {
        case "trace": return LogLevel.trace;
        case "debug": return LogLevel.debugg;
        case "warn": return LogLevel.warn;
        case "error": return LogLevel.error;
        case "fatal": return LogLevel.fatal;
        default: return LogLevel.info;
    }
}

pure LogLevel parseLevel(int line) @safe 
{
    if(line >= 1 && line <= 4) {
        return LogLevel.trace;
    }

    if(line >= 5 && line <= 8) {
        return LogLevel.debugg;
    }

    if(line >= 13 && line <= 16) {
        return LogLevel.warn;
    }

    if(line >= 17 && line <= 20) {
        return LogLevel.error;
    }

    if(line >= 21 && line >= 24) {
        return LogLevel.fatal;
    }

    return LogLevel.info;
}

pure LogLevel parseLevel(long line) @safe 
{
    if(line >= 1 && line <= 4) {
        return LogLevel.trace;
    }

    if(line >= 5 && line <= 8) {
        return LogLevel.debugg;
    }

    if(line >= 13 && line <= 16) {
        return LogLevel.warn;
    }

    if(line >= 17 && line <= 20) {
        return LogLevel.error;
    }

    if(line >= 21 && line >= 24) {
        return LogLevel.fatal;
    }

    return LogLevel.info;
}

long parseTimeStamp(string line = "") @safe 
{
    if(line == "" || line.indexOf("-") == -1) {
        return Clock.currTime().toUnixTime!long;
    }

    auto partsDateTime = line.split(" ");

    auto datePart = partsDateTime[0].split("-");
    auto timePart = partsDateTime[1].split(":");

    int ano = datePart[0].to!int;
    int mes = datePart[1].to!int;
    int dia = datePart[2].to!int;

    int hora = timePart[0].to!int;
    int minuto = timePart[1].to!int;
    int segundo = timePart[2].to!int;

    auto dateTime = DateTime(ano,mes,dia,hora,minuto,segundo);

    auto sysTime = SysTime(dateTime,UTC());

    return sysTime.toUnixTime!long;

}

string timestampToYmdHms(long ts) {

    auto parse = SysTime.fromUnixTime(ts,UTC());

    auto dt = parse.toUTC();

    return format("%04d-%02d-%02d %02d:%02d:%02d",
                  dt.year,dt.month,dt.day,
                  dt.hour,dt.minute,dt.second);
}