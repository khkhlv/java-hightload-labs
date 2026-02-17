#!/bin/bash

ASYNC_PROFILER_HOME=/Users/khkh1v/Downloads/async-profiler

# Сборка проекта
mvn clean package

# Запуск нагрузочного теста с профилированием
java -agentpath:${ASYNC_PROFILER_HOME}/lib/libasyncProfiler.dylib=start,event=cpu,file=profile.html -cp "target/classes:target/dependency/*" \
                                                                                                         ru.khkhlv.dijkstra.PerformanceRunner