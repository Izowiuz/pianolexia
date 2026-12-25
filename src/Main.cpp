#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQuickStyle>
#include <QStyleHints>
#include <QtQml/QQmlExtensionPlugin>
#include <spdlog/sinks/rotating_file_sink.h>
#include <spdlog/sinks/stdout_color_sinks.h>

#include "Logging.hpp"
#include "Pianolexia.hpp"
#include "Version.hpp"

// This is mine application-wide, static style plugin and I need to make Qt gods happy (mostly
// compiler / linker).
Q_IMPORT_QML_PLUGIN(PianolexiaStylePlugin)

int main(int argc, char* argv[])
{
    qputenv("QT_QUICK_FLICKABLE_WHEEL_DECELERATION", "100000");

    // Application setup.
    QGuiApplication::setApplicationName("Pianolexia");
    QGuiApplication::setApplicationVersion(QString::fromUtf8(pianolexia::version::string));
    QGuiApplication::setOrganizationName("impulse9studio");

    // I want my scrolls snappy.
    QGuiApplication::styleHints()->setWheelScrollLines(3);

    QQuickStyle::setStyle("PianolexiaStyle");

    // Logger setup.
    auto const consoleSink = std::make_shared<spdlog::sinks::stdout_color_sink_mt>();

    // TODO: file logs sink
    // auto fileSink = std::make_shared<spdlog::sinks::rotating_file_sink_mt>(
    //     (logDir + "/pianolexia.log").toStdString(), 5 * 1024 * 1024, 5, /*rotate_on_open*/ true);

    spdlog::set_default_logger(
        std::make_shared<spdlog::logger>("pianolexia", spdlog::sinks_init_list{ consoleSink }));
    spdlog::set_pattern("%H:%M:%S.%e %^%-5l%$ %s:%# %! | %v");
    spdlog::set_level(spdlog::level::trace);

    // Connect spdlog to Qt log.
    qInstallMessageHandler(messageHandler);

    qCInfo(pianolexia::lcApp()).noquote() << QGuiApplication::applicationName() << "version"
                                          << pianolexia::version::string << "says hello.";

    // Qt and Pianolexia setup.
    QGuiApplication app(argc, argv);
    pianolexia::Pianolexia pianolexia(&app);
    QQmlApplicationEngine engine;

    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        [] { QCoreApplication::exit(-1); },
        Qt::QueuedConnection);

    if (auto initializationResult = pianolexia.initialize(); !initializationResult) {
        engine.setInitialProperties({ { "message", initializationResult.error() } });
        engine.loadFromModule("Pianolexia", "StartupError");
    } else {
        engine.loadFromModule("Pianolexia", "Main");
    }

    return app.exec();
}