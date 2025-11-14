#INCLUDE "Protheus.ch"      
 
#define X3_USADO_EMUSO "€€€€€€€€€€€€€€ "
#define X3_USADO_NAOUSADO "€€€€€€€€€€€€€€€"
#define X3_USADO_NAOALTERA "€€€€€€€€€€€€€€° "		
#DEFINE X3_OBRIGAT "Á€" 
#DEFINE X3_NAOOBRIGAT "šÀ" 
 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UPDFAT   ³Autor³ Vendas - CRM            ³Data  ³14/01/2009|±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualizacao de dicionario de dados                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function UpdFAT()      

Local aRet := { {}, {}, {}, {}, {}, {}, {}, {}, {}, {} }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ESTRUTURA DO ARRAY aRET:                                             ³
//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³ aRet[01] - Array com os dados SX2                                    ³
//³ aRet[02] - Array com os dados SX3                                    ³
//³ aRet[03] - Array com os dados SIX                                    ³
//³ aRet[04] - Array com os dados SX7                                    ³
//³ aRet[05] - Funcao especifica para ser executada apos o Update        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aRet[01] := {'SX2', 1, AtuSX2()}
aRet[02] := {'SX3', 2, AtuSX3()}
aRet[03] := {'SIX', 1, AtuSIX()}
aRet[04] := {'SX7', 1, AtuSX7()}
aRet[10] := {'FUNC', 0, {{'FATATUSX1()'}, {'FATATUHLP()'}}} //FAZ AJUSTE DO SX1 E HELP

Return(aRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡…o    |   AtuSX3    ºAutor  ³ Vendas - CRM    ³Data  ³14/01/2009   |±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria os campos das tabelas no dicionario de dados.          º±±
±±º          |                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AtuSX3()
Local aRetSX3   := {}
Local cUsadoOpc		 := ""				// String que servira para cadastrar um campo como "USADO" em campos opcionais
Local cReservOpc	 := ""				// String que servira para cadastrar um campo como "Reservado" em campos opcionais

dbSelectArea("SX3")
SX3->(DbSetOrder(2))

If SX3->( dbSeek("A1_DDI") ) //Este campo eh opcional e permite alterar
	cUsadoOpc	:= SX3->X3_USADO
	cReservOpc	:= SX3->X3_RESERV
EndIf
			
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ F2_ADIANTA                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSeek("F2_ADIANTA"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SF2'}			, {'X3_ORDEM'	,'D6'},;
				{'X3_CAMPO'		, 'F2_ADIANTA'}		, {'X3_TIPO'	, 'N'},;
				{'X3_TAMANHO'	, 01}				, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Adiantamento?"}	, {'X3_TITSPA'	, "Adiantamento?"},;
				{'X3_TITENG'	, "Adiantamento?"}	, {'X3_DESCRIC'	, "Informar se permitirá a compensação de títulos do tipo RA para 'abater' o valor total da Nota."},;
				{'X3_DESCSPA'	, "Informar se permitirá a compensação de títulos do tipo RA para 'abater' o valor total da Nota."}	, {'X3_DESCENG'	, "Informar se permitirá a compensação de títulos do tipo RA para 'abater' o valor total da Nota."},;
				{'X3_PICTURE'	, ""}				, {'X3_VALID'	, ""},;
				{'X3_USADO'		, cUsadoOpc}		, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}				, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, cReservOpc}		, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}				, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}				, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}				, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}				, {'X3_CBOX'	, "1=Sim; 2-Não"},;
				{'X3_CBOXSPA'	, "1=Sim; 2-Não"}	, {'X3_CBOXENG'	, "1=Sim; 2-Não"},;
				{'X3_PICTVAR'	, ""}				, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}				, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}				, {'X3_PYME'	, "S"} })
				

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ F2_VLADIAN                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSeek("F2_VLADIAN"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SF2'}			, {'X3_ORDEM'	,'D7'},;
				{'X3_CAMPO'		, 'F2_VLADIAN'}		, {'X3_TIPO'	, 'N'},;
				{'X3_TAMANHO'	, 10}				, {'X3_DECIMAL'	, 2},;
				{'X3_TITULO'	, "Vl. Adiant."}	, {'X3_TITSPA'	, "Vl. Adiant."},;
				{'X3_TITENG'	, "Vl. Adiant."}	, {'X3_DESCRIC'	, "Efetua a soma de todos os títulos selecionados para utilização da compensação com a nota."},;
				{'X3_DESCSPA'	, "Efetua a soma de todos os títulos selecionados para utilização da compensação com a nota."}	, {'X3_DESCENG'	, "Efetua a soma de todos os títulos selecionados para utilização da compensação com a nota."},;
				{'X3_PICTURE'	, "@E 999,999.99"}	, {'X3_VALID'	, ""},;
				{'X3_USADO'		, cUsadoOpc}		, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}				, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, cReservOpc}		, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}				, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}				, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}				, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}				, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}				, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}				, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}				, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}				, {'X3_PYME'	, "S"} })

				
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ E1_ADINOTA                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSeek("E1_ADINOTA"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SE1'}			, {'X3_ORDEM'	,'K9'},;
				{'X3_CAMPO'		, 'E1_ADINOTA'}		, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 09}				, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Nota Adiant."}	, {'X3_TITSPA'	, "Nota Adiant."},;
				{'X3_TITENG'	, "Nota Adiant."}	, {'X3_DESCRIC'	, "Efetua o relacionamento entre o número do título (tipo RA) com a Nota de saída, permitindo que seja feita um adiantamento do valor e a compensação com o título."},;
				{'X3_DESCSPA'	, "Efetua o relacionamento entre o número do título (tipo RA) com a Nota de saída, permitindo que seja feita um adiantamento do valor e a compensação com o título."}	, {'X3_DESCENG'	, "Efetua o relacionamento entre o número do título (tipo RA) com a Nota de saída, permitindo que seja feita um adiantamento do valor e a compensação com o título."},;
				{'X3_PICTURE'	, "@!"}				, {'X3_VALID'	, ""},;
				{'X3_USADO'		, cUsadoOpc}		, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}				, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, cReservOpc}		, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}				, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}				, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}				, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}				, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}				, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}				, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}				, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}				, {'X3_PYME'	, "S"} })
				

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ E1_ADISER                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSeek("E1_ADISER"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SE1'}			, {'X3_ORDEM'	,'L0'},;
				{'X3_CAMPO'		, 'E1_ADISER'}		, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 03}				, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Série Adiant."}	, {'X3_TITSPA'	, "Série Adiant."},;
				{'X3_TITENG'	, "Série Adiant."}	, {'X3_DESCRIC'	, "Efetua o relacionamento entre a série do título (tipo RA) com a série da Nota, permitindo que seja feita um adiantamento do valor e a compensação com o título."},;
				{'X3_DESCSPA'	, "Efetua o relacionamento entre a série do título (tipo RA) com a série da Nota, permitindo que seja feita um adiantamento do valor e a compensação com o título."}	, {'X3_DESCENG'	, "Efetua o relacionamento entre a série do título (tipo RA) com a série da Nota, permitindo que seja feita um adiantamento do valor e a compensação com o título."},;
				{'X3_PICTURE'	, "@!"}				, {'X3_VALID'	, ""},;
				{'X3_USADO'		, cUsadoOpc}		, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}				, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, cReservOpc}		, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}				, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}				, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}				, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}				, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}				, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}				, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}				, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}				, {'X3_PYME'	, "S"} })
				
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ F2_REFDATA                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSeek("F2_REFDATA"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SF2'}			, {'X3_ORDEM'	,'D4'},;
				{'X3_CAMPO'		, 'F2_REFDATA'}		, {'X3_TIPO'	, 'D'},;
				{'X3_TAMANHO'	, 08}				, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Ref.Data"}		, {'X3_TITSPA'	, "Ref.Data"},;
				{'X3_TITENG'	, "Ref.Data"}		, {'X3_DESCRIC'	, "Informar a data de referência utilizada para a taxa do dólar."},;
				{'X3_DESCSPA'	, "Informar a data de referência utilizada para a taxa do dólar."}	, {'X3_DESCENG'	, "Informar a data de referência utilizada para a taxa do dólar."},;
				{'X3_PICTURE'	, "@R 99/99/99"}	, {'X3_VALID'	, ""},;
				{'X3_USADO'		, cUsadoOpc}		, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}				, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, cReservOpc}		, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}				, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}				, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}				, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}				, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}				, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}				, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}				, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}				, {'X3_PYME'	, "S"} })


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ F2_REFTAXA                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSeek("F2_REFTAXA"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SF2'}			, {'X3_ORDEM'	,'D5'},;
				{'X3_CAMPO'		, 'F2_REFTAXA'}		, {'X3_TIPO'	, 'N'},;
				{'X3_TAMANHO'	, 06}				, {'X3_DECIMAL'	, 2},;
				{'X3_TITULO'	, "Ref.Taxa"}		, {'X3_TITSPA'	, "Ref.Taxa"},;
				{'X3_TITENG'	, "Ref.Taxa"}		, {'X3_DESCRIC'	, "Informar a taxa de referência do dólar (utilizada em conjunto com a data de referência)."},;
				{'X3_DESCSPA'	, "Informar a taxa de referência do dólar (utilizada em conjunto com a data de referência)."}	, {'X3_DESCENG'	, "Informar a taxa de referência do dólar (utilizada em conjunto com a data de referência)."},;
				{'X3_PICTURE'	, "@R 999.99"}		, {'X3_VALID'	, ""},;
				{'X3_USADO'		, cUsadoOpc}		, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}				, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, cReservOpc}		, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}				, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}				, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}				, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}				, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}				, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}				, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}				, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}				, {'X3_PYME'	, "S"} })

//Busca o ultimo sequencial de campo p/ o ALIAS SA3
dbSelectArea("SX3")
SX3->(dbSetOrder(1))
SX3->(dbSeek("SA3"))
While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SA3" 
	cOrdem := SX3->X3_ORDEM     
	SX3->(dbSkip())
EndDo 

SX3->(dbSetOrder(2))
SX3->(DbSeek("A3_LEGADO"))
cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SA3'}			, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'A3_LEGADO'}		, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 06}				, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Legado"}			, {'X3_TITSPA'	, "Legado"},;
				{'X3_TITENG'	, "Legado"}			, {'X3_DESCRIC'	, "Num. do Legado"},;
				{'X3_DESCSPA'	, "Nro do Legajo"}	, {'X3_DESCENG'	, "Num. do Legado"},;
				{'X3_PICTURE'	, "@!"}				, {'X3_VALID'	, ""},;
				{'X3_USADO'		, X3_USADO_EMUSO}	, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}				, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, X3_NAOOBRIGAT}	, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}				, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}				, {'X3_VISUAL'	, ""},;
				{'X3_CONTEXT'	, ""}				, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}				, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}				, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}				, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}				, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}				, {'X3_PYME'	, "N"} })

SX3->(DbSeek("A3_ADMISS"))
cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SA3'}			, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'A3_ADMISS'}		, {'X3_TIPO'	, 'D'},;
				{'X3_TAMANHO'	, 08}				, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Data Admissao"}	, {'X3_TITSPA'	, "Fecha Ingresso"},;
				{'X3_TITENG'	, "Data Admissao"}	, {'X3_DESCRIC'	, "Num. do Legado"},;
				{'X3_DESCSPA'	, "Nro do Legajo"}	, {'X3_DESCENG'	, "Num. do Legado"},;
				{'X3_PICTURE'	, ""}				, {'X3_VALID'	, ""},;
				{'X3_USADO'		, X3_USADO_EMUSO}	, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}				, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, X3_NAOOBRIGAT}	, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}				, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}				, {'X3_VISUAL'	, ""},;
				{'X3_CONTEXT'	, ""}				, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}				, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}				, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}				, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}				, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}				, {'X3_PYME'	, "N"} })				

SX3->(DbSeek("A3_CONTRAT"))
cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SA3'}			, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'A3_CONTRAT'}		, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 10}				, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Contrato"}		, {'X3_TITSPA'	, "Contrato"},;
				{'X3_TITENG'	, "Contrato"}		, {'X3_DESCRIC'	, "Num. do Contrato"},;
				{'X3_DESCSPA'	, "Nro do Contrato"}, {'X3_DESCENG'	, "Num. do Contrato"},;
				{'X3_PICTURE'	, "@!"}				, {'X3_VALID'	, ""},;
				{'X3_USADO'		, X3_USADO_EMUSO}	, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}				, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, X3_NAOOBRIGAT}	, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}				, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}				, {'X3_VISUAL'	, ""},;
				{'X3_CONTEXT'	, ""}				, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}				, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}				, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}				, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}				, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}				, {'X3_PYME'	, "N"} })
	
SX3->(DbSeek("A3_MERCAD"))
cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SA3'}			, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'A3_MERCAD'}		, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 50}				, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Mercadoria"}		, {'X3_TITSPA'	, "Mercadoria"},;
				{'X3_TITENG'	, "Mercadoria"}		, {'X3_DESCRIC'	, "Mercadoria Vendida"},;
				{'X3_DESCSPA'	, "Mercadoria Vendida"}, {'X3_DESCENG'	, "Mercadoria Vendida"},;
				{'X3_PICTURE'	, "@!"}				, {'X3_VALID'	, ""},;
				{'X3_USADO'		, X3_USADO_EMUSO}	, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}				, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, X3_NAOOBRIGAT}	, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}				, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}				, {'X3_VISUAL'	, ""},;
				{'X3_CONTEXT'	, ""}				, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}				, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}				, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}				, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}				, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}				, {'X3_PYME'	, "N"} })

SX3->(DbSeek("A3_SALARIO"))
cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SA3'}			, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'A3_SALARIO'}		, {'X3_TIPO'	, 'N'},;
				{'X3_TAMANHO'	, 12}				, {'X3_DECIMAL'	, 2},;
				{'X3_TITULO'	, "Salario"}		, {'X3_TITSPA'	, "Salario"},;
				{'X3_TITENG'	, "Salario"}		, {'X3_DESCRIC'	, "MSalario Fixo"},;
				{'X3_DESCSPA'	, "Sueldo Garantido"}, {'X3_DESCENG'	, "Salario Fixo"},;
				{'X3_PICTURE'	, "@E 999,999,999.99"}, {'X3_VALID'	, ""},;
				{'X3_USADO'		, X3_USADO_EMUSO}	, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}				, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, X3_NAOOBRIGAT}	, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}				, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}				, {'X3_VISUAL'	, ""},;
				{'X3_CONTEXT'	, ""}				, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}				, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}				, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}				, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}				, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}				, {'X3_PYME'	, "N"} })

SX3->(DbSeek("A3_DIARIA"))
cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SA3'}			, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'A3_DIARIA'}		, {'X3_TIPO'	, 'N'},;
				{'X3_TAMANHO'	, 12}				, {'X3_DECIMAL'	, 2},;
				{'X3_TITULO'	, "Diaria"}			, {'X3_TITSPA'	, "Viáticos"},;
				{'X3_TITENG'	, "Diaria"}			, {'X3_DESCRIC'	, "Diaria"},;
				{'X3_DESCSPA'	, "Diaria"}			, {'X3_DESCENG'	, "Diaria"},;
				{'X3_PICTURE'	, "@E 999,999,999.99"}, {'X3_VALID'	, ""},;
				{'X3_USADO'		, X3_USADO_EMUSO}	, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}				, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, X3_NAOOBRIGAT}	, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}				, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}				, {'X3_VISUAL'	, ""},;
				{'X3_CONTEXT'	, ""}				, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}				, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}				, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}				, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}				, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}				, {'X3_PYME'	, "N"} })

SX3->(DbSeek("A3_OUTROS"))
cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SA3'}			, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'A3_OUTROS'}		, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 15}				, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "OUTROS"}			, {'X3_TITSPA'	, "OTROS"},;
				{'X3_TITENG'	, "OUTROS"}			, {'X3_DESCRIC'	, "OUTROS"},;
				{'X3_DESCSPA'	, "OUTROS"}			, {'X3_DESCENG'	, "OUTROS"},;
				{'X3_PICTURE'	, "@!"}      		, {'X3_VALID'	, ""},;
				{'X3_USADO'		, X3_USADO_EMUSO}	, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}				, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, X3_NAOOBRIGAT}	, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}				, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}				, {'X3_VISUAL'	, ""},;
				{'X3_CONTEXT'	, ""}				, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}				, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}				, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}				, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}				, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}				, {'X3_PYME'	, "N"} })

//Criacao de novos campos em uma tabela nova, nao precisa verificar ordem - Tabela DW0
SX3->(DbSeek("DA1_GRUPO"))
cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'DA1'}			, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'DA1_GRUPO'}		, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 4}				, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Grupo"}			, {'X3_TITSPA'	, "Grupo"},;
				{'X3_TITENG'	, "Group"}			, {'X3_DESCRIC'	, "Grupo de Produto"},;
				{'X3_DESCSPA'	, "Grupo de Producto"}			, {'X3_DESCENG'	, "Product Group"},;
				{'X3_PICTURE'	, "@!"}      		, {'X3_VALID'	, 'ExistCpo("SBM")'},;
				{'X3_USADO'		, X3_USADO_EMUSO}	, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, "SBM"}			, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, X3_NAOOBRIGAT}	, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, "S"}				, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}				, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}				, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}				, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}				, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}				, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}				, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}				, {'X3_PYME'	, "S"} })

SX3->(DbSeek("DV9_FILIAL"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, "DV9"}			, {'X3_ORDEM'	,'01'},;
				{'X3_CAMPO'		, "DV9_FILIAL"}		, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, FWGETTAMFILIAL}	, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Filial"}			, {'X3_TITSPA'	, "Sucursal"},;
				{'X3_TITENG'	, "Branch"}			, {'X3_DESCRIC'	, "Filial do Sistema"},;
				{'X3_DESCSPA'	, "Sucursal"}		, {'X3_DESCENG'	, "Branch of the system."},;
				{'X3_PICTURE'	, "@!"}      		, {'X3_VALID'	, ""},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}				, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, X3_OBRIGAT}		, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}				, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}				, {'X3_VISUAL'	, ""},;
				{'X3_CONTEXT'	, ""}				, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}				, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}				, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}				, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}				, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}				, {'X3_PYME'	, "N"} }) 
        
SX3->(DbSeek("DV9_TARIFA"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, "DV9"}			, {'X3_ORDEM'	,'02'},;
				{'X3_CAMPO'		, "DV9_TARIFA"}		, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 7}				, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Tarifa"}			, {'X3_TITSPA'	, ""},;
				{'X3_TITENG'	, ""}				, {'X3_DESCRIC'	, "Codigo da Tarifa"},;
				{'X3_DESCSPA'	, ""}				, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, "@!"}      		, {'X3_VALID'	, 'ExistChav("DV9")'},;
				{'X3_USADO'		, X3_USADO_EMUSO}	, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}				, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, X3_OBRIGAT}		, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}				, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}				, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}				, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}				, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}				, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}				, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}				, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}				, {'X3_PYME'	, "S"} })       

SX3->(DbSeek("DV9_KM"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, "DV9"}			, {'X3_ORDEM'	,'03'},;
				{'X3_CAMPO'		, "DV9_KM"}			, {'X3_TIPO'	, 'N'},;
				{'X3_TAMANHO'	, 7}				, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Dist.Entrega"}	, {'X3_TITSPA'	, ""},;
				{'X3_TITENG'	, ""}				, {'X3_DESCRIC'	, "Distancia de Entrega"},;
				{'X3_DESCSPA'	, ""}				, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, "@E 9,999,999"} 	, {'X3_VALID'	, 'Positivo()'},;
				{'X3_USADO'		, X3_USADO_EMUSO}	, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}				, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, X3_OBRIGAT}		, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}				, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}				, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}				, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}				, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}				, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}				, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}				, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}				, {'X3_PYME'	, "S"} }) 
				
SX3->(DbSeek("DV9_VALOR"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, "DV9"}			, {'X3_ORDEM'	,'04'},;
				{'X3_CAMPO'		, "DV9_VALOR"}		, {'X3_TIPO'	, 'N'},;
				{'X3_TAMANHO'	, 12}				, {'X3_DECIMAL'	, 2},;
				{'X3_TITULO'	, "Valor Frete"}	, {'X3_TITSPA'	, ""},;
				{'X3_TITENG'	, ""}				, {'X3_DESCRIC'	, "Valor do Frete"},;
				{'X3_DESCSPA'	, ""}				, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, "@E 999,999,999.99"} 	, {'X3_VALID'	, 'Positivo()'},;
				{'X3_USADO'		, X3_USADO_EMUSO}	, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}				, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, X3_NAOOBRIGAT}	, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}				, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}				, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}				, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}				, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}				, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}				, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}				, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}				, {'X3_PYME'	, "S"} }) 

SX3->(DbSeek("DV9_TIPVAL"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, "DV9"}			, {'X3_ORDEM'	,'05'},;
				{'X3_CAMPO'		, "DV9_TIPVAL"}		, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 1}				, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Tipo Valo"}		, {'X3_TITSPA'	, ""},;
				{'X3_TITENG'	, ""}				, {'X3_DESCRIC'	, "Tipo do Valor do Frete"},;
				{'X3_DESCSPA'	, ""}				, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, "@!"} 			, {'X3_VALID'	, 'Pertence("123")'},;
				{'X3_USADO'		, X3_USADO_EMUSO}	, {'X3_RELACAO'	, "1"},;
				{'X3_F3'		, ""}				, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, X3_OBRIGAT}		, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}				, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}				, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}				, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}				, {'X3_CBOX'	, "1=Tonelada;2=Peso;3=Valor Fixo"},;
				{'X3_CBOXSPA'	, "1=Tonelada;2=Peso;3=Valor Fixo"}				, {'X3_CBOXENG'	, "1=Tonelada;2=Peso;3=Valor Fixo"},;
				{'X3_PICTVAR'	, ""}				, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}				, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}				, {'X3_PYME'	, "S"} }) 

	
//Busca o ultimo sequencial de campo p/ o ALIAS SC5
dbSelectArea("SX3")
SX3->(dbSetOrder(1))
SX3->(dbSeek("SC5"))
While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SC5" 
	cOrdem := SX3->X3_ORDEM     
	SX3->(dbSkip())
EndDo   
cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)

SX3->(dbSetOrder(2))
SX3->(DbSeek("C5_KM"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, "SC5"}			, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, "C5_KM"}			, {'X3_TIPO'	, 'N'},;
				{'X3_TAMANHO'	, 7}				, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Dist.Entrega"}	, {'X3_TITSPA'	, ""},;
				{'X3_TITENG'	, ""}				, {'X3_DESCRIC'	, "Distância de Entrega"},;
				{'X3_DESCSPA'	, ""}				, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, "@E 9,999,999"} 	, {'X3_VALID'	, 'Positivo() .And. a410FreteP()'},;
				{'X3_USADO'		, X3_USADO_EMUSO}	, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}				, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, X3_NAOOBRIGAT}	, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}				, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}				, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "V"}				, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}				, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}				, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}				, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}				, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}				, {'X3_PYME'	, "S"} }) 

SX3->(DbSeek("C5_VLR_FRT"))
cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, "SC5"}			, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, "C5_VLR_FRT"}		, {'X3_TIPO'	, 'N'},;
				{'X3_TAMANHO'	, 12}				, {'X3_DECIMAL'	, 2},;
				{'X3_TITULO'	, "Frete Pauta"}	, {'X3_TITSPA'	, ""},;
				{'X3_TITENG'	, ""}				, {'X3_DESCRIC'	, "Valor do Frete de Pauta"},;
				{'X3_DESCSPA'	, ""}				, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, "@E 999,999,999.99"} , {'X3_VALID'	, 'Positivo() .Or. Vazio()'},;
				{'X3_USADO'		, X3_USADO_EMUSO}	, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}				, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, X3_NAOOBRIGAT}	, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}				, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}				, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}				, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}				, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}				, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}				, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}				, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}				, {'X3_PYME'	, "S"} }) 

//Busca o ultimo sequencial de campo p/ o ALIAS SF2
dbSelectArea("SX3")
SX3->(dbSetOrder(1))
SX3->(dbSeek("SF2"))
While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SF2" 
	cOrdem := SX3->X3_ORDEM     
	SX3->(dbSkip())
EndDo   

SX3->(DbSeek("F2_VLR_FRT"))
SX3->(dbSetOrder(2))
cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, "SF2"}			, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, "F2_VLR_FRT"}		, {'X3_TIPO'	, 'N'},;
				{'X3_TAMANHO'	, 12}				, {'X3_DECIMAL'	, 2},;
				{'X3_TITULO'	, "Frete Pauta"}	, {'X3_TITSPA'	, ""},;
				{'X3_TITENG'	, ""}				, {'X3_DESCRIC'	, "Valor do Frete de Pauta"},;
				{'X3_DESCSPA'	, ""}				, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, "@E 999,999,999.99"} , {'X3_VALID'	, 'MaFisRef("NF_VLR_FRT","MT100",M->F2_VLR_FRT)'},;
				{'X3_USADO'		, X3_USADO_EMUSO}	, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}				, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, X3_NAOOBRIGAT}	, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}				, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}				, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}				, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}				, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}				, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}				, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}				, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}				, {'X3_PYME'	, "S"} }) 

dbSelectArea("SX3")
dbsetOrder(2)
If dbSeek("C6_LOTECTL")
	If ! "S" $ Upper(SX3->X3_PYME)
		AAdd(aRetSX3, {{'X3_CAMPO'		, "C6_LOTECTL"},	{'X3_PYME'	, "S"} }) 
	EndIf
EndIf
If dbSeek("C6_NUMLOTE")
	If ! "S" $ Upper(SX3->X3_PYME)
		AAdd(aRetSX3, {{'X3_CAMPO'		, "C6_NUMLOTE"},	{'X3_PYME'	, "S"} }) 
	EndIf
EndIf
If dbSeek("C6_DTVALID")
	If ! "S" $ Upper(SX3->X3_PYME)
		AAdd(aRetSX3, {{'X3_CAMPO'		, "C6_DTVALID"},	{'X3_PYME'	, "S"} }) 
	EndIf
EndIf
If dbSeek("C6_POTENCI")
	If ! "S" $ Upper(SX3->X3_PYME)
		AAdd(aRetSX3, {{'X3_CAMPO'		, "C6_POTENCI"},	{'X3_PYME'	, "S"} })
	EndIf
EndIf

If dbSeek("C9_LOTECTL")
	If ! "S" $ Upper(SX3->X3_PYME)
		AAdd(aRetSX3, {{'X3_CAMPO'		, "C9_LOTECTL"},	{'X3_PYME'	, "S"} })
	EndIf
EndIf
If dbSeek("C9_NUMLOTE")
	If ! "S" $ Upper(SX3->X3_PYME)
		AAdd(aRetSX3, {{'X3_CAMPO'		, "C9_NUMLOTE"},	{'X3_PYME'	, "S"} })
	EndIf
EndIf
If dbSeek("C9_DTVALID")
	If ! "S" $ Upper(SX3->X3_PYME)
		AAdd(aRetSX3, {{'X3_CAMPO'		, "C9_DTVALID"},	{'X3_PYME'	, "S"} })
	EndIf
EndIf
If dbSeek("C9_POTENCI")
	If ! "S" $ Upper(SX3->X3_PYME)
		AAdd(aRetSX3, {{'X3_CAMPO'		, "C9_POTENCI"},	{'X3_PYME'	, "S"} })
	EndIf
EndIf

If dbSeek("D2_LOTECTL")
	If ! "S" $ Upper(SX3->X3_PYME)
		AAdd(aRetSX3, {{'X3_CAMPO'		, "D2_LOTECTL"},	{'X3_PYME'	, "S"} })
	EndIf
EndIf
If dbSeek("D2_NUMLOTE")
	If ! "S" $ Upper(SX3->X3_PYME)
		AAdd(aRetSX3, {{'X3_CAMPO'		, "D2_NUMLOTE"},	{'X3_PYME'	, "S"} })
	EndIf
EndIf
If dbSeek("D2_DTVALID")
	If ! "S" $ Upper(SX3->X3_PYME)
		AAdd(aRetSX3, {{'X3_CAMPO'		, "D2_DTVALID"},	{'X3_PYME'	, "S"} })
	EndIf
EndIf
If dbSeek("D2_POTENCI")
	If ! "S" $ Upper(SX3->X3_PYME)
		AAdd(aRetSX3, {{'X3_CAMPO'		, "D2_POTENCI"},	{'X3_PYME'	, "S"} })
	EndIf
EndIf

If dbSeek("C0_LOCALIZ")
	If ! "N" $ Upper(SX3->X3_PYME)
		AAdd(aRetSX3, {{'X3_CAMPO'		, "C0_LOCALIZ"},	{'X3_PYME'	, "N"} })
	EndIf
EndIf   
   
Return aRetSX3


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FATAtuSX1 ³Autor  ³ Vendas - CRM          ³Data  ³14/01/2009|±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos SX1                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FAT                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FATATUSX1()
//				X1_GRUPO   X1_ORDEM   X1_PERGUNT X1_PERSPA X1_PERENG  X1_VARIAVL X1_TIPO    X1_TAMANHO X1_DECIMAL X1_PRESEL
//				X1_GSC     X1_VALID   X1_VAR01   X1_DEF01  X1_DEFSPA1 X1_DEFENG1 X1_CNT01   X1_VAR02   X1_DEF02
//				X1_DEFSPA2 X1_DEFENG2 X1_CNT02   X1_VAR03  X1_DEF03   X1_DEFSPA3 X1_DEFENG3 X1_CNT03   X1_VAR04   X1_DEF04
// 				X1_DEFSPA4 X1_DEFENG4 X1_CNT04   X1_VAR05  X1_DEF05   X1_DEFSPA5 X1_DEFENG5 X1_CNT05   X1_F3      X1_GRPSXG X1_PYME
Local aSX1   	:= {}
Local aEstrut	:= {}
Local nI      	:= 0
Local nJ      	:= 0
Local lSX1	 	:= .F.                              
Local cTexto 	:= ''
Local aHelpPor	:=	{}
Local aHelpEng	:=	{}
Local aHelpSpa	:=	{}
Local nTamSx1Grp:= Len(SX1->X1_GRUPO)

aEstrut:= {	"X1_GRUPO"  ,"X1_ORDEM"  ,"X1_PERGUNT","X1_PERSPA","X1_PERENG" ,"X1_VARIAVL","X1_TIPO"   ,"X1_TAMANHO","X1_DECIMAL","X1_PRESEL",;
	"X1_GSC"    ,"X1_VALID"  ,"X1_VAR01"  ,"X1_DEF01" ,"X1_DEFSPA1","X1_DEFENG1","X1_CNT01"  ,"X1_VAR02"  ,"X1_DEF02"  ,;
	"X1_DEFSPA2","X1_DEFENG2","X1_CNT02"  ,"X1_VAR03" ,"X1_DEF03"  ,"X1_DEFSPA3","X1_DEFENG3","X1_CNT03"  ,"X1_VAR04"  ,"X1_DEF04",;
	"X1_DEFSPA4","X1_DEFENG4","X1_CNT04"  ,"X1_VAR05" ,"X1_DEF05"  ,"X1_DEFSPA5","X1_DEFENG5","X1_CNT05"  ,"X1_F3"     ,"X1_GRPSXG","X1_PYME"}

aHelpPor	:=	{}
aHelpEng	:=	{}
aHelpSpa	:=	{}

AADD(aHelpPor,"Data inicio de emissao dos dados     " )
AADD(aHelpSpa,"Fecha inicial de emision de datos    " )
AADD(aHelpEng,"Data inicio de emissao dos dados     " )

aAdd (aSx1, {PadR("MTRAR3",nTamSx1Grp), "01", "Data de ? ", "¿De Fecha?", "Data de ? ",;	 
	        "mv_ch1", "D", 8, 0, 0,"G", "", "mv_par01", "", "",  "", "", "", "", "", "",;
			"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
PutSX1Help("P.MTRAR301.",aHelpPor,aHelpEng,aHelpSpa)

aHelpPor	:=	{}
aHelpEng	:=	{}
aHelpSpa	:=	{}
AADD(aHelpPor,"Data final de emissao dos dados  " )
AADD(aHelpSpa,"Fecha final de emision de datos  " )
AADD(aHelpEng,"Data final de emissao dos dados  " )

aAdd (aSx1, {PadR("MTRAR3",nTamSx1Grp), "02", "Data Ate ? ", "¿A Fecha? ", "Data Ate ? ",;	 
	        "mv_ch2", "D", 8, 0, 0,"G", "", "mv_par02", "", "",  "", "", "", "", "", "",;
			"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
PutSX1Help("P.MTRAR302.",aHelpPor,aHelpEng,aHelpSpa)

aHelpPor	:=	{}
aHelpEng	:=	{}
aHelpSpa	:=	{}
AADD(aHelpPor, "Considera a data de :                  " )
AADD(aHelpPor, "Emissao - docs emitidos no periodo     " )
AADD(aHelpPor, "Cobrança - docs cancelados no periodo  " )
AADD(aHelpPor, "Ambas - todos os docs no periodo       " )

AADD(aHelpSpa, "Considera la Fecha de :                " )
AADD(aHelpSpa, "Emision - docs emitidos en el periodo  " )
AADD(aHelpSpa, "Cobranza - docs anulados en el periodo " )
AADD(aHelpSpa, "Ambas - todos los docs en el periodo   " )

AADD(aHelpEng, "Considera a data de :                  " )
AADD(aHelpEng, "Emissao - docs emitidos no periodo     " )
AADD(aHelpEng, "Cobranza - docs cancelados no periodo  " )
AADD(aHelpEng, "Ambas - todos os docs no periodo       " )

aAdd (aSx1, {PadR("MTRAR3",nTamSx1Grp), "03", "Considera Data ? ", "¿Considera Fecha ? ", "Considera Data ? ",;	 
	        "mv_ch3", "N", 1, 0, 0,"C", "", "mv_par03", "Emissao", "Emision",  "Emissao", "", "", "Cobranca", "Cobranza", "Cobranca",;
			"", "", "Ambas", "Ambas",  "Ambas", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
PutSX1Help("P.MTRAR303.",aHelpPor,aHelpEng,aHelpSpa)

aHelpPor	:=	{}
aHelpEng	:=	{}
aHelpSpa	:=	{}
AADD(aHelpPor,"A partir do vendedor                 " )
AADD(aHelpSpa,"Del vendedor                         " )
AADD(aHelpEng,"A partir do vendedor                 " )

aAdd (aSx1, {PadR("MTRAR3",nTamSx1Grp), "04", "Do Vendedor ? ", "¿De Vendedor ? ", "Do Vendedor ? ",;	 
	        "mv_ch4", "C", 6, 0, 0,"G", "", "mv_par04", "", "",  "", "", "", "", "", "",;
			"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "SA3", "", "S" })
PutSX1Help("P.MTRAR304.",aHelpPor,aHelpEng,aHelpSpa)

aHelpPor	:=	{}
aHelpEng	:=	{}
aHelpSpa	:=	{}
AADD(aHelpPor,"Ate o Vendedor                         ")
AADD(aHelpSpa,"Al Vendedor                            ")
AADD(aHelpEng,"Ate o Vendedor                         ")

aAdd (aSx1, {PadR("MTRAR3",nTamSx1Grp), "05", "Ate o Vendedor ? ", "¿A Vendedor ? ", "Ate o Vendedor ? ",;	 
	        "mv_ch5", "C", 6, 0, 0,"G", "", "mv_par05", "", "",  "", "", "", "", "", "",;
			"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "SA3", "", "S" })
PutSX1Help("P.MTRAR305.",aHelpPor,aHelpEng,aHelpSpa)

aHelpPor	:=	{}
aHelpEng	:=	{}
aHelpSpa	:=	{}
AADD(aHelpPor,"Inclui Notas de Credito ?            " )
AADD(aHelpSpa,"Incluye Notas de Credito ?           " )
AADD(aHelpEng,"Inclui Notas de Credito ?            " )

aAdd (aSx1, {PadR("MTRAR3",nTamSx1Grp), "06", "Inclui N.Credito? ", "¿Incluye N.Credito?", "Inclui N.Credito",;	 
	        "mv_ch6", "N", 1, 0, 0,"C", "", "mv_par06", "SIM", "SI",  "SIM", "", "", "NAO", "NO", "NAO",;
			"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
PutSX1Help("P.MTRAR306.",aHelpPor,aHelpEng,aHelpSpa)   

aHelpPor	:=	{}
aHelpEng	:=	{}
aHelpSpa	:=	{}
AADD(aHelpPor,"Inclui Notas de Debito ?              ")
AADD(aHelpSpa,"Incluye Notas de Debito ?             ")
AADD(aHelpEng,"Inclui Notas de Debito ?              ")

aAdd (aSx1, {PadR("MTRAR3",nTamSx1Grp), "07", "Inclui N.Debito? ", "¿Incluye N.Debito?", "Inclui N.Debito",;	 
	        "mv_ch7", "N", 1, 0, 0,"C", "", "mv_par07", "SIM", "SI",  "SIM", "", "", "NAO", "NO", "NAO",;
			"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
PutSX1Help("P.MTRAR307.",aHelpPor,aHelpEng,aHelpSpa) 

aHelpPor	:=	{}
aHelpEng	:=	{}
aHelpSpa	:=	{}
AADD(aHelpPor,"Moeda a ser considerada na impressao ")
AADD(aHelpSpa,"Moneda considerada en la impresion   ")
AADD(aHelpEng,"Moeda a ser considerada na impressao ")

aAdd (aSx1, {PadR("MTRAR3",nTamSx1Grp), "08", "Qual Moeda ?", "¿Que Moneda?", "Qual Moeda ?",;	 
	        "mv_ch8", "N", 1, 0, 0,"C", "", "mv_par08", "Moeda 1", "Moneda 1",  "Moeda 1", "", "", "Moeda 2", "Moneda 2", "Moeda 2",;
			"", "", "Moeda 3", "Moneda 3",  "Moeda 3", "", "", "Moeda 4", "Moneda 4", "Moeda 4", "", "", "Moeda 5", "Moneda 5", "Moeda 5", "", "", "", "S" })
PutSX1Help("P.MTRAR308.",aHelpPor,aHelpEng,aHelpSpa)

aHelpPor	:=	{}
aHelpEng	:=	{}
aHelpSpa	:=	{}
AADD(aHelpPor, "Moeda a ser convertida na  impressao   " )
AADD(aHelpPor, "do relatorio                           " )
AADD(aHelpSpa, "Moneda convertida en la impresion      " )
AADD(aHelpSpa, "del informe                            " )
AADD(aHelpEng, "Moeda a ser convertida na  impressao   " )
AADD(aHelpEng, "do relatorio                           " )

aAdd (aSx1, {PadR("MTRAR3",nTamSx1Grp), "09", "Outras Moedas", "Otras Monedas", "Outras Moedas",;	 
	        "mv_cha", "N", 1, 0, 0,"C", "", "mv_par09", "Converte", "Convierte",  "Converte", "", "", "Nao Imprime", "No Imprime", "Nao Imprime",;
			"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
PutSX1Help("P.MTRAR309.",aHelpPor,aHelpEng,aHelpSpa) 

ProcRegua(Len(aSX1))

dbSelectArea("SX1")
dbSetOrder(1)
For nI:= 1 To Len(aSX1)
	If !Empty(aSX1[nI][1])
		If !dbSeek(aSX1[nI,1]+aSX1[nI,2])
			lSX1	:= .T.
			RecLock("SX1",.T.)

			For nJ:=1 To Len(aSX1[nI])
				If !Empty(FieldName(FieldPos(aEstrut[nJ])))
					FieldPut(FieldPos(aEstrut[nJ]),aSX1[nI,nJ])
				EndIf
			Next nJ

			dbCommit()
			MsUnLock()
			IncProc("Atualizando Perguntas ...")
		EndIf
	EndIf
Next nI

If lSX1
	cTexto += "Incluidas novas perguntas no SX1."+CHR(13)+CHR(10)
EndIf
Return cTexto

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³   AtuSX7 ³Autor  ³ Vendas - CRM          ³Data  ³14/01/2009|±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX7 - Gatilhos      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Atualizacao SIGAFAT                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AtuSX7()
Local aRetSX7   := {}

AAdd(aRetSX7, {	{'X7_CAMPO'			, 'DA1_CODPRO' },;
				{'X7_SEQUENC'		, "003" },;
				{'X7_REGRA'			, "Space(Len(SBM->BM_GRUPO))"},;
				{'X7_CDOMIN'		, 'DA1_GRUPO' },;
				{'X7_TIPO'			, 'P' },;
				{'X7_SEEK'			, 'N' },;
				{'X7_ALIAS'			, '' },;
				{'X7_ORDEM'			, 0  },;
				{'X7_CHAVE'			, '' },;
				{'X7_PROPRI'		, 'S' },;
				{'X7_CONDIC'		, "!Empty(M->DA1_CODPRO)" };
				})
				
AAdd(aRetSX7, {	{'X7_CAMPO'			, 'DA1_GRUPO' },;
				{'X7_SEQUENC'		, "001" },;
				{'X7_REGRA'			, "Space(Len(SB1->B1_COD))"},;
				{'X7_CDOMIN'		, 'DA1_CODPRO' },;
				{'X7_TIPO'			, 'P' },;
				{'X7_SEEK'			, 'N' },;
				{'X7_ALIAS'			, '' },;
				{'X7_ORDEM'			, 0  },;
				{'X7_CHAVE'			, '' },;
				{'X7_PROPRI'		, 'S' },;
				{'X7_CONDIC'		, "!Empty(M->DA1_GRUPO)" };
				})
				
AAdd(aRetSX7, {	{'X7_CAMPO'			, 'DA1_GRUPO' },;
				{'X7_SEQUENC'		, "002" },;
				{'X7_REGRA'			, ""},;
				{'X7_CDOMIN'		, 'DA1_DESCRI' },;
				{'X7_TIPO'			, 'P' },;
				{'X7_SEEK'			, 'N' },;
				{'X7_ALIAS'			, '' },;
				{'X7_ORDEM'			, 0  },;
				{'X7_CHAVE'			, '' },;
				{'X7_PROPRI'		, 'S' },;
				{'X7_CONDIC'		, "!Empty(M->DA1_GRUPO)" };
				})
				
AAdd(aRetSX7, {	{'X7_CAMPO'			, 'DA1_GRUPO' },;
				{'X7_SEQUENC'		, "003" },;
				{'X7_REGRA'			, "0"},;
				{'X7_CDOMIN'		, 'DA1_PRCBAS' },;
				{'X7_TIPO'			, 'P' },;
				{'X7_SEEK'			, 'N' },;
				{'X7_ALIAS'			, '' },;
				{'X7_ORDEM'			, 0  },;
				{'X7_CHAVE'			, '' },;
				{'X7_PROPRI'		, 'S' },;
				{'X7_CONDIC'		, "!Empty(M->DA1_GRUPO)" };
				})

Return(aRetSX7)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³   AtuSIX ³ Autor ³ Vendas - CRM          ³Data  ³14/01/2009|±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de processamento da gravacao do SIX - Indices        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Atualizacao SIGAFAT                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AtuSIX()
Local aRetSIX := {}

AAdd(aRetSIX, {	{'INDICE'		, 'DA1'},;
				{'ORDEM'		, '4'},;
				{'CHAVE'		, 'DA1_FILIAL+DA1_CODTAB+DA1_GRUPO+DA1_INDLOT+DA1_ITEM'},;
				{'DESCRICAO'	, 'Cod. Tabla + Grupo de Producto + Intervalo + Item'},;
				{'DESCSPA'		, 'Table Code + Product Group + Range + Item'},;
				{'DESCENG'		, 'Table Code + Product Group + Range + Item'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})

AAdd(aRetSIX, {	{'INDICE'		, 'DV9'},;
				{'ORDEM'		, '1'},;
				{'CHAVE'		, 'DV9_FILIAL+DV9_TARIFA'},;
				{'DESCRICAO'	, 'Tarifa'},;
				{'DESCSPA'		, 'Tarifa'},;
				{'DESCENG'		, 'Tarifa'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})	
		
Return(aRetSIX)


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³   AtuSX2 ³Autor  ³ Vendas - CRM          ³Data  ³14/01/2009|±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de processamento da gravacao do SX2 - Arquivos       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Atualizacao SIGAFAT                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AtuSX2()
Local aRetSX2  := {}
Local cPath    := Posicione('SX2',1,'SC5','X2_PATH')
Local cNomeArq := ''
Local aAreaSX2 := SX2->(GetArea())

cNomeArq := SubStr( Posicione('SX2',1,'SC5','X2_ARQUIVO'),4,5 )

AAdd(aRetSX2, {	{'X2_CHAVE'		, 'DV9' },;
				{'X2_PATH'		, cPath },;
				{'X2_ARQUIVO'	, 'DV9' + cNomeArq },;
				{'X2_NOME'		, 'PAUTA DE FRETE' },;
				{'X2_NOMESPA'	, 'PAUTA DE FRETE' },;
				{'X2_NOMEENG'	, 'PAUTA DE FRETE' },;
				{'X2_DELET'		,0},;
				{'X2_MODO'		,'C'},;
				{'X2_TTS'		,""},;
				{'X2_ROTINA'	,""},;
				{'X2_UNICO'		,"DV9_FILIAL+DV9_TARIFA"},;
				{'X2_PYME'	,"S"} })  
								
RestArea(aAreaSX2)	
Return(aRetSX2)


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FATAtuHLP³Autor  ³ Vendas - CRM          ³Data  ³14/01/2009|±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de processamento da gravacao do HELP                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Atualizacao SIGAFAT                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function FATATUHLP()
Local	aHelpPor,aHelpEng,aHelpEsp

aHelpPor	:=	{"Informar o Grupo de Produtos"}
aHelpEng	:=	{"Informar o Grupo de Produtos"}
aHelpEsp	:=	{"Informar o Grupo de Produtos"}
PutHelp("PDA1_GRUPO",aHelpPor,aHelpEng,aHelpEsp,.T.)

Return

