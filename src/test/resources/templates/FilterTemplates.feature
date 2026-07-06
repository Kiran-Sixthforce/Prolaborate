# ======================================================
# IMPORTANT: RootPackage & Source Name Usage Rule
# ======================================================
# RootPackage:
#   - Represents the navigation path in the package tree
#   - Use '>' to separate hierarchy levels
#   - SHOULD NOT include the final selectable package
#
# Source Name:
#   - Represents the final package/element to be selected
#   - Must be a direct child of the last RootPackage node
#
# Example:
# Tree:
#   Enterprise Architecture Model
#     └── LargeDiag
#           └── Package2
#
# To select Package2:
# | RootPackage | Enterprise Architecture Model > LargeDiag |
# | Source Name | Package2                                  |
#
# DO NOT include Package2 in RootPackage
# ======================================================



# Chart config Templates
#
# ===============================
# Level 1 Filter Configuration
# ===============================
# | RootPackage                       |                          |
# | Source Name                       |                          |
# | Filter by Type                    |                          |
# | Filter by Stereotype              |                          |
# | Fully Qualified Name              | true / false             |
# | Filter by Property Type           |                          |
# | Property Search                   |                          |
# | Condition                         |                          |
# | Filter Value(s)                   |                          |
# | Group Level by                    |                          |
# | Group Level Search                |                          |
# | Color-code pie based on           |                          |
# | Color-code pie based on Type Name |                          |
# | Display Label Section             |                          |
# | Display Label Field               |                          |
#
#
#
# ===============================
# Level 2 Filter Configuration
# ===============================
# | Choose connector direction        |                          |
# | Choose connector Type             |                          |
# | Choose connector Stereotype       |                          |
# | Fully Qualified Name              | true / false             |
# | Filter by Type                    |                          |
# | Filter by Stereotype              |                          |
# | Filter by Property Type           |                          |
# | Property Search                   |                          |
# | Condition                         |                          |
# | Filter Value(s)                   |                          |
# | Color-code pie based on           |                          |
# | Color-code pie based on Type Name |                          |
# | Display Label Section             |                          |
# | Display Label Field               |                          |
#
#
#	==============================
#	Single level Bar/Stacked Bar Chart
#	=============================
#| WidgetName                           | Widget1                       |
#| RootPackage                          |                               |
#| Source Name                          |                               |
#| Specify Type                         |                               |
#| Specify Stereotype                   |                               |
#| Fully Qualified Name                 |                               |
#| Filter by Property Type              |                               |
#| Property Search                      |                               |
#| Condition                            |                               |
#| Filter Value(s)                      |                               |
#| Y-Axis Property Type                 |                               |
#| Y-Axis Property Name                 |                               |
#| Group values in Y-axis Property Type |                               |
#| Group values in Y-axis Property Name |                               |
#| Group values By                      | Property/Value                |
#| X-Axis By                            | Count/Sum                     |
#| X-Axis Property Type                 |                               |
#| X-Axis Property Name                 |                               |
#
#
#
#
# ==============================
#	Single level Column/Stacked Column Chart
#	=============================
#| WidgetName                           | Widget1                       |
#| RootPackage                          |                               |
#| Source Name                          |                               |
#| Specify Type                         |                               |
#| Specify Stereotype                   |                               |
#| Fully Qualified Name                 |                               |
#| Filter by Property Type              |                               |
#| Property Search                      |                               |
#| Condition                            |                               |
#| Filter Value(s)                      |                               |
#| X-Axis Property Type                 |                               |
#| X-Axis Property Name                 |                               |
#| Group values in X-axis Property Type |                               |
#| Group values in X-axis Property Name |                               |
#| Group values By                      | Property/Value                |
#| Y-Axis By                            | Count/Sum                     |
#| Y-Axis Property Type                 |                               |
#| Y-Axis Property Name                 |                               |
#
#
#
#
# ==============================
#	Single level Pie/Donut Chart
#	=============================
#| WidgetName                           | Widget1                       |
#| RootPackage                          |                               |
#| Source Name                          |                               |
#| Specify Type                         |                               |
#| Specify Stereotype                   |                               |
#| Fully Qualified Name                 |                               |
#| Filter by Property Type              |                               |
#| Property Search                      |                               |
#| Condition                            |                               |
#| Filter Value(s)                      |                               |
#| Build Chart based on                 |                               |
#| Build Chart based on Search          |                               |
#
#
#
#
# ==============================
#	Single level Bubble Chart
#	=============================
#| WidgetName                            | Widget1											|
#| RootPackage                           |															|
#| Source Name                           |															|
#| Specify Type                          |															|
#| Specify Stereotype                    |															|
#| Fully Qualified Name                  |															|
#| Filter by Property Type               |															|
#| Property Search                       |															|
#| Condition                             |															|
#| Filter Value(s)                       |															|
#| X-Axis Property Type                  |															|
#| X-Axis Property Name                  |															|
#| Y-Axis Property Type                  |															|
#| Y-Axis Property Name                  |															|
#| Display Label Property Type           |															|
#| Display Label Property Name           |															|
#| Size of Bubble based on By            | Count/Sum                    |
#| Size of Bubble based on Property Type |															|
#| Size of Bubble based on Property Name |															|
#
#
#
#
# ==============================
#	Single level RoadMap Chart
#	=============================
#| WidgetName                                      | Widget1						|
#| RootPackage                                     |										|
#| Source Name                                     |										|
#| Specify Type                                    |										|
#| Specify Stereotype                              |										|
#| Fully Qualified Name                            |										|
#| Filter by Property Type                         |										|
#| Property Search                                 |										|
#| Condition                                       |										|
#| Filter Value(s)                                 |										|
#| Date Format                                     |										|
#| Start Date Property Type                        |										|
#| Start Date Property Name                        |										|
#| End Date Property Type                          |										|
#| End Date Property Name                          |										|
#| Color-code Roadmap items based on Property Type |										|
#| Color-code Roadmap items based on Property Name |										|
#| Group Roadmap Items By Property Type            |										|
#| Group Roadmap Items By Property Name            |										|


