#Include 'Protheus.ch'

Function SmZ12Template()

If SmCanTemplate("Z12")
	SmArrTemplate("Z12", temp())
EndIf

Return

Static Function temp()
Return { ;
	{"Z12_CODIGO", "Z12_NOME", "Z12_TIPO"};
,	{"001", "VISA DEBITO", "1"};
,	{"002", "VISA CREDITO", "2"};
,	{"003", "MASTERCARD DEBITO", "1"};
,	{"004", "MASTERCARD CREDITO", "2"};
,	{"005", "AMERICAN EXPRESS", "2"};
,	{"006", "DINERS CLUB", "2"};
,	{"007", "ELO DEBITO", "1"};
,	{"008", "ELO CREDITO", "2"};
,	{"009", "VISA VALE REFEICAO", "3"};
,	{"010", "VISA VALE ALIMENTACAO", "4"};
,	{"011", "SODEXO REFEICAO", "3"};
,	{"012", "SODEXO ALIMENTACAO", "4"};
,	{"013", "AURA", "2"};
,	{"014", "DISCOVER", "2"};
,	{"015", "GOOD CARD", "2"};
,	{"016", "JBC", "2"};
,	{"017", "MAIS!", "2"};
,	{"018", "SORO CRED", "2"};
,	{"019", "BONUS CBA", "2"};
,	{"020", "CABAL VALE REFEICAO", "3"};
,	{"021", "CABAL VALE ALIMENTACAO", "4"};
,	{"022", "SAPORE BENEFICIOS REFEICAO", "3"};
,	{"023", "SAPORE BENEFICIOS ALIMENTACAO", "4"};
,	{"024", "POLICARD", "2"};
,	{"025", "VEROCHEQUE", "2"};
,	{"900", "DEBITO NAO IDENTIFICADO", "1"};
,	{"901", "CREDITO NAO IDENTIFICADO", "2"};
,	{"902", "REFEICAO NAO IDENTIFICADO", "2"};
,	{"903", "ALIMENTACAO NAO IDENTIFICADO", "2"};
}

