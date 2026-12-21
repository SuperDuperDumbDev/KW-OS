#include "kwoslearningcenter.h"

#include <KPluginFactory>

K_PLUGIN_CLASS_WITH_JSON(KWOSLearningCenter, "kcm_kwos_learningcenter.json")

KWOSLearningCenter::KWOSLearningCenter(QObject *parent, const KPluginMetaData &data)
    : KQuickConfigModule(parent, data)
{
    setButtons(Help);
}

#include "kwoslearningcenter.moc"
