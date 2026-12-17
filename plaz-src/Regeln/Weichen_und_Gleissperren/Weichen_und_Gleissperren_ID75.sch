<?xml version="1.0" encoding="UTF-8" standalone="no"?><planpro:pattern xmlns:planpro="http://www.plan-pro.org/regeln/struktur" xmlns:iso="http://purl.oclc.org/dsdl/schematron">
	<iso:pattern abstract="true" fpi="07EF2940-AA02-42AF-A542-26C14C316D5A" id="ID75-abstract" planpro:arbeitspaket="Weichen_und_Gleissperren" planpro:version="1.10.0.3" see="Weichen_und_Gleissperren_ID75"><iso:title>Anzahl Weichen-Komponenten je -Element für DKW</iso:title><iso:p>
			<planpro:description format="xhtml"><p xmlns="http://www.w3.org/1999/xhtml">Bei doppelten Kreuzungsweichen sollen einem Weichen-Element genau zwei Weichen-Komponenten zugeordnet sein.</p>
<p xmlns="http://www.w3.org/1999/xhtml">Wenn W_Kr_Gsp_Element.ID_W_Kr_Anlage → W_Kr_Anlage.W_Kr_Anlage_Allg.W_Kr_Art ==</p>
<ul xmlns="http://www.w3.org/1999/xhtml">
<li><code>DKW</code>,</li>
<li><code>DBKW</code>,</li>
</ul>
<p xmlns="http://www.w3.org/1999/xhtml">dann müssen hierauf genau 2 W_Kr_Gsp_Komponente mit W_Kr_Gsp_Element ← W_Kr_Gsp_Komponente.ID_W_Kr_Gsp_Element verweisen.</p>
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
					Dem doppelten Kreuzungsweichen-Element sind genau zwei Weichen-Komponenten zugeordnet.
				</planpro:success>
				<planpro:error>
					Dem doppelten Kreuzungsweichen-Element sind [weniger/mehr] als zwei Weichen-Komponenten zugeordnet.
				</planpro:error>
			</planpro:test>
			<planpro:output>W_Kr_Gsp_Element</planpro:output>
		</iso:p><iso:include href="../incomplete/W_Kr_Gsp_Element-nil_ID_W_Kr_Anlage.xml"/><iso:include href="../incomplete/W_Kr_Gsp_Element-miss_W_Kr_Anlage.xml"/><iso:include href="../incomplete/W_Kr_Gsp_Element-nil_W_Kr_Art.xml"/><iso:rule context="W_Kr_Gsp_Element[../(parent::LST_Zustand_Ziel | parent::LST_Zustand)][fx:WGsp-W_Kr_Gsp_Element-W_Kr_Art(current(), parent::*, $relevante-W_Kr_Art)]" role="$Role">
			<iso:let name="verweisende_Komponenten" value="key('W_Kr_Gsp_Komponente-fuerW_Kr_Gsp_Element', Identitaet/Wert, parent::*)"/>
			<iso:let name="AnzahlVerweisendeKomponenten" value="count($verweisende_Komponenten)"/>
			<iso:assert diagnostics="guid typ bereich aufbau s1 s2 s3 s4 s5 s6 s7" test="$AnzahlVerweisendeKomponenten = 2">Dem doppelten Kreuzungsweichen-Element sind <iso:value-of select="if ($AnzahlVerweisendeKomponenten gt 2) then 'mehr' else 'weniger'"/> als zwei Weichen-Komponenten zugeordnet.</iso:assert>
		</iso:rule></iso:pattern>

	<iso:pattern id="ID75" is-a="ID75-abstract"><iso:param name="Role" value="error"/><iso:param name="relevante-W_Kr_Art" value="('DKW','DBKW')"/><iso:param name="ignore-W_Kr_Art" value="('ABW','ABW/IBW','BKr','DW','EABKW','EBKW','EIBKW','Eins. DW','EKW','EW','IBKr','IBW','IBW/ABW','Flachkreuzung','Klothoidenweiche','Korbbogenweiche','Kr','sonstige','Sym. ABW','ZHA','ZHV ABW','ZHV IBW')"/></iso:pattern>

</planpro:pattern>