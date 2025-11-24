import QtQuick

QtObject {
    required property string title
    // Limit the list to Chapter objects
    default property list<Chapter> chapters
}
