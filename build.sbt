name := """lumen"""
version := "1.0"
scalaVersion := "2.13.18"

lazy val root = (project in file("."))
  .enablePlugins(PlayScala)

libraryDependencies ++= Seq(
  guice,
  jdbc,
  evolutions,
  "org.playframework.anorm" %% "anorm"               % "2.9.1",
  "com.h2database"           % "h2"                   % "2.2.224",
  "com.vladsch.flexmark"     % "flexmark-all"         % "0.64.8",
  "com.googlecode.owasp-java-html-sanitizer" % "owasp-java-html-sanitizer" % "20240325.1"
)

// Skip scaladoc to speed up compilation
Compile / doc / sources := Seq.empty

ThisBuild / scalacOptions ++= Seq(
  "-deprecation",
  "-feature"
)

PlayKeys.devSettings := Seq(
  "play.server.http.address" -> "0.0.0.0",
  "play.server.http.port"    -> "9000"
)
