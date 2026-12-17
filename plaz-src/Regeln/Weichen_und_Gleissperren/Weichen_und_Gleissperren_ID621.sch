<?xml version="1.0" encoding="UTF-8" standalone="no"?><planpro:pattern xmlns:planpro="http://www.plan-pro.org/regeln/struktur" xmlns:iso="http://purl.oclc.org/dsdl/schematron">
	<iso:pattern abstract="true" fpi="21B7D2BF-8C14-48BF-BA5C-C5511F48571A" id="ID621-abstract" planpro:arbeitspaket="Weichen_und_Gleissperren" planpro:version="1.10.0.3" see="Weichen_und_Gleissperren_ID621"><iso:title>Anzahl Weichen-Komponenten je -Element für DW und EKW</iso:title><iso:p>
			<planpro:description format="xhtml"><p xmlns="http://www.w3.org/1999/xhtml">Bei Doppelweichen oder Einfachen Kreuzungsweichen ist einem Weichen-Element genau eine Weichen-Komponente zugeordnet.</p>
<p xmlns="http://www.w3.org/1999/xhtml">Wenn W_Kr_Gsp_Element.ID_W_Kr_Anlage → W_Kr_Anlage.W_Kr_Anlage_Allg.W_Kr_Art ==</p>
<ul xmlns="http://www.w3.org/1999/xhtml">
<li><code>DW</code>,</li>
<li><code>Eins. DW</code>,</li>
<li><code>EKW</code>,</li>
<li><code>EBKW</code>,</li>
<li><code>EIBKW</code>,</li>
<li><code>EABKW</code>,</li>
</ul>
<p xmlns="http://www.w3.org/1999/xhtml">dann muss hierauf genau 1 W_Kr_Gsp_Komponente mit W_Kr_Gsp_Element ← W_Kr_Gsp_Komponente.ID_W_Kr_Gsp_Element verweisen.</p>
</planpro:description>
			<planpro:comment>
				Eine fehlende W_Kr_Gsp_Komponente ist ein Fehler.

				Prüfung entfällt, falls:
				- ID_W_Kr_Anlage nil
				- referenzierte W_Kr_Anlage fehlend
				- W_Kr_Art nil
			</planpro:comment>
			<planpro:test>
				<planpro:success>					
					Dem [Doppelweichen-Element/einfachen Kreuzungsweichen-Element] ist genau eine Weichen-Komponente zugeordnet.							
				</planpro:success>
				<planpro:error>
					Dem [Doppelweichen-Element/einfachen Kreuzungsweichen-Element] [ist keine/sind mehr als eine] Weichen-Komponente zugeordnet.
				</planpro:error>
			</planpro:test>
			<planpro:output>W_Kr_Gsp_Element</planpro:output>
		</iso:p><iso:include href="../incomplete/W_Kr_Gsp_Element-nil_ID_W_Kr_Anlage.xml"/><iso:include href="../incomplete/W_Kr_Gsp_Element-miss_W_Kr_Anlage.xml"/><iso:include href="../incomplete/W_Kr_Gsp_Element-nil_W_Kr_Art.xml"/><iso:rule context="W_Kr_Gsp_Element[../(parent::LST_Zustand_Ziel | parent::LST_Zustand)][fx:WGsp-W_Kr_Gsp_Element-W_Kr_Art(current(), parent::*, $relevante-W_Kr_Art)]" role="$Role">
			<iso:let name="verweisende_Komponenten" value="key('W_Kr_Gsp_Komponente-fuerW_Kr_Gsp_Element', Identitaet/Wert, parent::*)"/>
			<iso:let name="AnzahlVerweisendeKomponenten" value="count($verweisende_Komponenten)"/>
			<iso:assert diagnostics="guid typ bereich aufbau s1 s2 s3 s4 s5 s6 s7" test="$AnzahlVerweisendeKomponenten = 1">Dem <iso:value-of select="if (key('W_Kr_Anlage', ID_W_Kr_Anlage/Wert, parent::*)/W_Kr_Anlage_Allg/W_Kr_Art/Wert = ('DW','Eins. DW')) then 'Doppelweichen-Element' else 'einfachen Kreuzungsweichen-Element'"/> <iso:value-of select="if ($AnzahlVerweisendeKomponenten gt 1) then ' sind mehr als eine' else ' ist keine'"/> Weichen-Komponente zugeordnet.</iso:assert>
		</iso:rule></iso:pattern>

	<iso:pattern id="ID621" is-a="ID621-abstract"><iso:param name="Role" value="error"/><iso:param name="relevante-W_Kr_Art" value="('DW','Eins. DW','EKW','EBKW','EIBKW','EABKW')"/><iso:param name="ignore-W_Kr_Art" value="('ABW','ABW/IBW','BKr','DBKW','DKW','EW','IBKr','IBW','IBW/ABW','Flachkreuzung','Klothoidenweiche','Korbbogenweiche','Kr','sonstige','Sym. ABW','ZHA','ZHV ABW','ZHV IBW')"/></iso:pattern>

</planpro:pattern>