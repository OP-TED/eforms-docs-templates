<#-- The SDK major version comes from the generator (mdm-cli process-asciidoc --sdk-major-version).
     For SDK 2, show the EFX-2 text of the rules; otherwise, and when it is not given, the EFX-1 text. -->
<#assign efx2 = (sdkMajorVersion!"") == "2">
= Business rules for notice sub-type `${notice_type_details.noticeId}`
:navtitle: Business Rules

<#list notice_type_details.ruleTypes?sort_by("type") as ruleType>
== `${ruleType.type!"-"}`
<#-- Column widths: the SDK 2 rule identifiers (R-xxx-xxx) are shorter than the SDK 1 ones
     (BR-BT-00001-0155); the severity column fits the word "Severity". -->
<#if efx2>
[cols="<6,<10,<24,>5", role="fixed-layout"]
<#else>
[cols="<8,<10,<20,>5", role="fixed-layout"]
</#if>
|====
h| Business Rule h| Field h|Details h|Severity
<#list ruleType.rules as rule>
h|<#if rule.id?has_content!false>`${rule.id}`</#if>
h|<#if rule.fieldId?has_content!false>`${rule.fieldId}`</#if>
a|<#if rule.pattern?has_content!false>
.RegEx pattern
[source, RegEx, subs="none"]
----
${rule.pattern.value?replace("|", "\\|")}
----
</#if>
<#if rule.interval?has_content!false>Interval: `${rule.interval.lowerValue} - ${rule.interval.higherValue}`</#if>
<#if rule.codeListId?has_content!false>Codelist: `${rule.codeListId}`</#if>
<#if ruleType.type == "mandatory" || ruleType.type == "allowed" || ruleType.type == "forbidden">
<#assign word = ruleType.type>
<#else>
<#assign word = "applies">
</#if> 
<#if rule.condition?has_content!false>
<#assign conditionEfx = efx2?then(rule.condition.expressionEfx2, rule.condition.expressionEfx)>
<#if conditionEfx == "NEVER" || conditionEfx == "FALSE">
*Never ${word}* in notice sub-type ${notice_type_details.noticeId}.
<#elseif conditionEfx == "ALWAYS" || conditionEfx == "TRUE">
*Always ${word}* in notice sub-type ${notice_type_details.noticeId}.
<#else>
*${word?cap_first} if* ${rule.condition.description}.

<#-- TEDEFO-4238: escape '|' to '\|' so pipes in the EFX don't break the AsciiDoc table. -->
.Condition in EFX
[source, EFX]
----
${conditionEfx?replace("|", "\\|")}
----
</#if>
<#else>
*Always ${word}* in notice sub-type ${notice_type_details.noticeId}.
</#if>
|<#if rule.severity?has_content!false>`${rule.severity}`</#if>
</#list>
|====

</#list>