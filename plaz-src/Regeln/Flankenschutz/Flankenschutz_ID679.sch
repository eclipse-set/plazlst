<?xml version="1.0" encoding="UTF-8" standalone="no"?><planpro:pattern xmlns:planpro="http://www.plan-pro.org/regeln/struktur" xmlns:iso="http://purl.oclc.org/dsdl/schematron">
  <iso:pattern abstract="true" fpi="11282A7F-B10A-4C88-AD97-59AC80F48EAA" id="ID679-abstract" planpro:arbeitspaket="Flankenschutz" planpro:version="1.10.0.3" see="Flankenschutz_ID679"><iso:title>"Fahrt über" nur bei Weiche/Kreuzung als Flankenschutz-Anforderer</iso:title><iso:p>
      <planpro:description format="xhtml"><p xmlns="http://www.w3.org/1999/xhtml">Die Angabe "Fahrt über" darf nur vorhanden sein, wenn als Flankenschutz-Anforderer eine Weiche oder Kreuzung ausgewählt wurde.</p>
<p xmlns="http://www.w3.org/1999/xhtml">Wenn Fla_Schutz.Fla_Schutz_Anforderer.Fahrt_Ueber vorhanden ist,
dann muss Fla_Schutz.Fla_Schutz_Anforderer.ID_Anforderer_Element → W_Kr_Gsp_Element.Weiche_Element existieren.</p>
</planpro:description>
      <planpro:comment>
        Fehlendes referenziertes W_Kr_Gsp_Element als ID_Anforderer_Element ist ein Fehler.
        
        Prüfung entfällt, falls
        - Fahrt_Ueber nil
        - ID_Anforderer_Element nil
      </planpro:comment>
      <planpro:test>
        <planpro:success>
          Die Angabe "Fahrt über" ist vorhanden und als Flankenschutz-Anforderer ist eine Weiche oder Kreuzung angegeben. 
        </planpro:success>
        <planpro:error>
          Die Angabe "Fahrt über" ist vorhanden, als Flankenschutz-Anforderer ist jedoch keine Weiche oder Kreuzung angegeben. 
        </planpro:error>
      </planpro:test>
      <planpro:output>Fla_Schutz</planpro:output>
    </iso:p><iso:include href="../incomplete/Fla_Schutz-nil_Fahrt_ueber.xml"/><iso:include href="../incomplete/Fla_Schutz-nil_ID_Anforderer_Element.xml"/><iso:rule context="Fla_Schutz[../(parent::LST_Zustand_Ziel | parent::LST_Zustand)][Fla_Schutz_Anforderer/Fahrt_Ueber]" role="$Role">
      <iso:let name="w-kr-gsp-element" value="key('W_Kr_Gsp_Element', Fla_Schutz_Anforderer/ID_Anforderer_Element/Wert, parent::*)"/>
      <iso:assert diagnostics="guid typ bereich aufbau s1 s2 s3 s4 s5 s6 s7" test="$w-kr-gsp-element/Weiche_Element">Die Angabe "Fahrt über" ist vorhanden, als Flankenschutz-Anforderer ist jedoch keine Weiche oder Kreuzung angegeben.</iso:assert>	
    </iso:rule></iso:pattern>
  
  <iso:pattern id="ID679" is-a="ID679-abstract"><iso:param name="Role" value="error"/></iso:pattern>
  
</planpro:pattern>