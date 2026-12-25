#pragma once

#include <QAbstractListModel>
#include <QList>
#include <QtQml/qqmlregistration.h>

#include "Profile.hpp"

namespace pianolexia::profile
{

// Model containing all profiles data.

class ProfilesModel final : public QAbstractListModel
{
    Q_OBJECT
    Q_DISABLE_COPY_MOVE(ProfilesModel)
    QML_ELEMENT
    QML_UNCREATABLE("Owned by Pianolexia C++ side")

public:
    enum Role { NameRole = Qt::UserRole + 1, TypeRole };
    Q_ENUM(Role)

    using QAbstractListModel::QAbstractListModel;

    ~ProfilesModel() override = default;

    // QAbstractListModel interface --->

    int rowCount(QModelIndex const& parent = {}) const override;
    QVariant data(QModelIndex const& index, int role) const override;
    QHash<int, QByteArray> roleNames() const override;

    // QAbstractListModel interface <---

    // Replaces all profiles, e.g. after scanning the profiles' folder.
    void reset(QList<ProfileParameters> profiles);

    // Appends a single profile to the model.
    void append(ProfileParameters const& profile);

    // Checks if profile with given name exists.
    bool profileExists(QString const& profileName) const;

private:
    QList<ProfileParameters> m_profiles;
};

}   // namespace pianolexia::profile
