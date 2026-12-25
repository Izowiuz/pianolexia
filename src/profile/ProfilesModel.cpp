#include "ProfilesModel.hpp"

#include <utility>

namespace pianolexia::profile
{

int ProfilesModel::rowCount(QModelIndex const& parent) const
{
    if (parent.isValid()) {
        return 0;
    }

    return static_cast<int>(m_profiles.size());
}

QVariant ProfilesModel::data(QModelIndex const& index, int const role) const
{
    if (!checkIndex(index, CheckIndexOption::IndexIsValid | CheckIndexOption::ParentIsInvalid)) {
        return {};
    }

    auto const& profile = m_profiles.at(index.row());

    switch (role) {
    case NameRole:
        return profile.name;
    case TypeRole:
        return QVariant::fromValue(profile.type);
    default:
        return {};
    }
}

QHash<int, QByteArray> ProfilesModel::roleNames() const
{
    return { { NameRole, "name" }, { TypeRole, "type" } };
}

void ProfilesModel::reset(QList<ProfileParameters> profiles)
{
    beginResetModel();

    m_profiles = std::move(profiles);

    endResetModel();
}

void ProfilesModel::append(ProfileParameters const& profile)
{
    auto const row = rowCount();

    beginInsertRows(QModelIndex(), row, row);

    m_profiles.append(profile);

    endInsertRows();
}

}   // namespace pianolexia::profile
