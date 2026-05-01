module test.collector.tcp_socket_strategy_test;
import kcollector.collector.strategies.tcp_socket_strategy : TCPSocketStrategy;
import kcollector.collector.manager_collector : Collector;
import kcollector.parsers.jsonlog : JsonLogParser;
import std.parallelism;
import std.socket : TcpSocket, InternetAddress;
import core.thread : Thread;
import std.datetime : msecs;


unittest
{
   TCPSocketStrategy tcpServer = new TCPSocketStrategy("127.0.0.1",8080);
 
   Collector collector = new Collector([new JsonLogParser()]); 

   auto serverTest = task({
      tcpServer.run(collector);
    });

   serverTest.executeInNewThread();

   Thread.sleep(100.msecs);

   auto clientTest = task({
       auto client = new TcpSocket();

      client.connect(new InternetAddress("127.0.0.1",8080));

      client.send( cast( const(ubyte)[])`{"msg":"ok"}\n`);

      client.close();
    });

   clientTest.executeInNewThread();

 
}