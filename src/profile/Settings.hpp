#pragma once

#include <QObject>
#include <QtQml/qqmlregistration.h>
#include <expected>

namespace pianolexia::profile
{

// Settings helper class for Pianolexia. Mostly does silly stuff with QSettings.

class Settings final : public QObject
{
    Q_OBJECT
    Q_DISABLE_COPY_MOVE(Settings)
    QML_ELEMENT
    QML_UNCREATABLE("Owned by Pianolexia C++ side")

public:
    using QObject::QObject;

    // Checks if given filePath contains valid settings file. File is valid if:
    //  * it exists
    //  * it contains [General].profileName entry
    static bool isValid(QString const& filePath);

    // Returns file name as specified for a given profile.
    static QString fileNameForProfile(QString const& profileName);

    // Creates settings file in specified location, for specified profile name.
    static std::expected<void, QString> create(QString const& filePath, QString const& profileName);
};

}   // namespace pianolexia::profile
