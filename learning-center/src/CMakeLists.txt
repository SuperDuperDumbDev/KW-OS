kcmutils_add_qml_kcm(kcm_kwos_learningcenter)
target_sources(kcm_kwos_learningcenter PRIVATE
    kwoslearningcenter.cpp
    kwoslearningcenter.h
)
target_link_libraries(kcm_kwos_learningcenter PRIVATE
    Qt::Quick
    KF6::CoreAddons
    KF6::KCMUtils
    KF6::I18n
)
