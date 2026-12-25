#pragma once

#include <QLoggingCategory>
#include <source_location>
#include <spdlog/spdlog.h>

namespace pianolexia
{

Q_DECLARE_LOGGING_CATEGORY(lcApp)
Q_DECLARE_LOGGING_CATEGORY(lcMidi)
Q_DECLARE_LOGGING_CATEGORY(lcSound)
Q_DECLARE_LOGGING_CATEGORY(lcStorage)
Q_DECLARE_LOGGING_CATEGORY(lcNotification)
Q_DECLARE_LOGGING_CATEGORY(lcProfile)

}   // namespace pianolexia

// Non Qt-standard printers

inline QDebug operator<<(QDebug dbg, std::source_location const& loc)
{
    QDebugStateSaver saver(dbg);
    dbg.nospace().noquote() << loc.file_name() << ':' << loc.line() << ' ' << loc.function_name();
    return dbg;
}

// Qt-to-spdlog world wrapper.
inline void messageHandler(QtMsgType type, QMessageLogContext const& ctx, QString const& msg)
{
    auto const level = [type] {
        switch (type) {
        case QtDebugMsg:
            return spdlog::level::debug;
        case QtInfoMsg:
            return spdlog::level::info;
        case QtWarningMsg:
            return spdlog::level::warn;
        case QtCriticalMsg:
            return spdlog::level::err;
        case QtFatalMsg:
            return spdlog::level::critical;
        }
        return spdlog::level::info;
    }();

    spdlog::default_logger_raw()->log(
        spdlog::source_loc{ (ctx.file != nullptr) ? ctx.file : "",
                            ctx.line,
                            (ctx.function != nullptr) ? ctx.function : "" },
        level,
        "[{}] {}",
        (ctx.category != nullptr) ? ctx.category : "",
        msg.toStdString());
}
