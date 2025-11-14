#INCLUDE "Protheus.ch"      
 
#define X3_USADO_EMUSO 	"€€€€€€€€€€€€€€ "
#define X3_USADO_NAOUSADO 	"€€€€€€€€€€€€€€€"
#define X3_USADO_NAOALTERA "€€€€€€€€€€€€€€° "		
#define X3_USADO_CPOESPEC 	"€€€€€€€€€€€€€€ "		
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UPDTmkFull|Autor³ Vendas - CRM            ³Data  ³18/01/2009|±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualizacao de dicionario de dados                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function UpdTMK()      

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
aRet[05] := {'SX6', 1, AtuSX6()}
aRet[06] := {'SXB', 1, AtuSXB()}
aRet[07] := {'SXA', 1, AtuSXA()}
aRet[10] := {'FUNC', 0, {{"TMKATUHLP()"}, {"TMKATUSX1()"}, {"UpdHelpDesk()"}}} 
				//DESCOMENTAR UpdModAtend(), SOMENTE DEPOIS DE CRIAR INDICES E CAMPOS
Return(aRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡…o    |   AtuSX3    ºAutor  ³ Vendas - CRM    ³Data  ³18/01/2009   |±±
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

dbSelectArea("SX3")
SX3->(dbSetOrder(1))
SX3->(dbSeek("SCJ"))
While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SCJ" 
	cOrdem := SX3->X3_ORDEM     
	SX3->(dbSkip())
EndDo   
cOrdem	:= Val(RetAsc(SX3->X3_ORDEM,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)

SX3->(DbSetOrder(2))			
If !SX3->(DbSeek("CJ_PROPOST"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SCJ'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'CJ_PROPOST'}			, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Proposta No."}		, {'X3_TITSPA'	, "Proposta No."},;
				{'X3_TITENG'	, "Proposta No."}		, {'X3_DESCRIC'	, "Proposta Comercial"},;
				{'X3_DESCSPA'	, "Proposta Comercial"}	, {'X3_DESCENG'	, "Proposta Comercial"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ""},;
				{'X3_USADO'		, X3_USADO_NAOALTERA}	, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "’A"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'		, "N"}				, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'		, "N"}})
EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("CJ_NROPOR"))
cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SCJ'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'CJ_NROPOR'}			, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Oportunidade"}		, {'X3_TITSPA'	, "Oportunidade"},;
				{'X3_TITENG'	, "Oportunidade"}		, {'X3_DESCRIC'	, "Oportunidade de Venda"},;
				{'X3_DESCSPA'	, "Oportunidade de Venda"}	, {'X3_DESCENG'	, "Oportunidade de Venda"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ""},;
				{'X3_USADO'		, X3_USADO_NAOALTERA}	, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "’A"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'		, "N"}				, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'		, "N"}})
					
	aPHelpPor := {"Numero da oportunidade"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PCJ_NROPOR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("CJ_REVISA"))    
cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SCJ'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'CJ_REVISA'}			, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 02}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Revisao Op."}		, {'X3_TITSPA'	, "Revisao Op."},;
				{'X3_TITENG'	, "Revisao Op."}		, {'X3_DESCRIC'	, "Revisao da Oportunidade"},;
				{'X3_DESCSPA'	, "Revisao da Oportunidade"}	, {'X3_DESCENG'	, "Revisao da Oportunidade"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ""},;
				{'X3_USADO'		, X3_USADO_NAOALTERA}	, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "’A"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'		, "N"}				, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'		, "N"}})
		
	aPHelpPor := {"Revisao da oportunidade"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PCJ_REVISA",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

SX3->(dbSetOrder(1))
SX3->(dbSeek("SA3"))
While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SA3" 
	cOrdem := SX3->X3_ORDEM     
	SX3->(dbSkip())
EndDo 
cOrdem	:= Val(RetAsc(SX3->X3_ORDEM,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("A3_CARGO"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SA3'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'A3_CARGO'}			, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Cargo"}				, {'X3_TITSPA'	, "Cargo"},;
				{'X3_TITENG'	, "Cargo"}				, {'X3_DESCRIC'	, "Cargo do vendedor"},;
				{'X3_DESCSPA'	, "Cargo do vendedor"}	, {'X3_DESCENG'	, "Cargo do vendedor"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, "Vazio().OR.ExistCpo('SUM')"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, "SUM"}				, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "’A"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, ""}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, "1"}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
	
	aPHelpPor := {"Cargo do vendedor"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PA3_CARGO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf              

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("A3_REGSLA"))
cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SA3'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'A3_REGSLA'}			, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Registro SLA"}		, {'X3_TITSPA'	, "Registro SLA"},;
				{'X3_TITENG'	, "Registro SLA"}		, {'X3_DESCRIC'	, "Registro ID do SLA"},;
				{'X3_DESCSPA'	, "Registro ID do SLA"}	, {'X3_DESCENG'	, "Registro ID do SLA"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ""},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}	, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, "SUM"}				, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "’A"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, ""}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
	aPHelpPor := {"Registro (ID) que é referente ao controle de SLA"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PA3_REGSLA",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADJ_FILIAL"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADJ'}				, {'X3_ORDEM'	,"01"},;
				{'X3_CAMPO'		, 'ADJ_FILIAL'}			, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, FWGETTAMFILIAL}		, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Filial"}				, {'X3_TITSPA'	, "Sucursal"},;
				{'X3_TITENG'	, "Branch"}				, {'X3_DESCRIC'	, "Filial do Sistema"},;
				{'X3_DESCSPA'	, "Sucursal"}			, {'X3_DESCENG'	, "Branch of the System"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ""},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}	, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "€€"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
	aPHelpPor := {"Filial do Sistema"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADJ_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADJ_NROPOR"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADJ'}				, {'X3_ORDEM'	,"02"},;
				{'X3_CAMPO'		, 'ADJ_NROPOR'}			, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Oportunidade"}		, {'X3_TITSPA'	, "Oportunidade"},;
				{'X3_TITENG'	, "Oportunidade"}		, {'X3_DESCRIC'	, "Código oportunidade"},;
				{'X3_DESCSPA'	, "Código oportunidade"}, {'X3_DESCENG'	, "Código oportunidade"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ""},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}	, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "€€"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
	
	aPHelpPor := {"Código da oportunidade "}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADJ_NROPOR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)		
EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADJ_REVISA"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADJ'}				, {'X3_ORDEM'	,"03"},;
				{'X3_CAMPO'		, 'ADJ_REVISA'}			, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 02}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Revisao"}		, {'X3_TITSPA'	, "Revisao"},;
				{'X3_TITENG'	, "Revisao"}		, {'X3_DESCRIC'	, "Revisao da oportunidade"},;
				{'X3_DESCSPA'	, "Revisao da oportunidade"}	, {'X3_DESCENG'	, "Revisao da oportunidade"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ""},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}	, {'X3_RELACAO'	, "01"},;
				{'X3_F3'		, ""}				, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "‚À"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
	aPHelpPor := {"Revião da oportunidade "}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADJ_REVISA",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)		
EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADJ_HISTOR"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADJ'}				, {'X3_ORDEM'	,"04"},;
				{'X3_CAMPO'		, 'ADJ_HISTOR'}			, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 01}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Historico"}			, {'X3_TITSPA'	, "Historico"},;
				{'X3_TITENG'	, "Historico"}			, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, "Indica registro historico"}	, {'X3_DESCENG'	, "Indica registro historico"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, "Pertence('12')"},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}	, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}				, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "‚À"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, "1=Sim;2=Nao"},;
				{'X3_CBOXSPA'	, "1=Sim;2=Nao"}		, {'X3_CBOXENG'	, "1=Sim;2=Nao"},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
	aPHelpPor := {"Indica registro historico"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADJ_HISTOR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)				
EndIf

SX3->(DbSetOrder(2))                 
If !SX3->(DbSeek("ADJ_CATEG"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADJ'}				, {'X3_ORDEM'	,"05"},;
				{'X3_CAMPO'		, 'ADJ_CATEG'}			, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Categoria"}		, {'X3_TITSPA'	, "Categoria"},;
				{'X3_TITENG'	, "Categoria"}		, {'X3_DESCRIC'	, "Categoria"},;
				{'X3_DESCSPA'	, "Categoria"}	, {'X3_DESCENG'	, "Categoria"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, "ExistCpo('ACU')"},;
				{'X3_USADO'		, X3_USADO_EMUSO}	, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}				, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "ƒ€"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, "S"}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, ""}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
	aPHelpPor := {"Categoria"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADJ_CATEG",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf                                                         

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADJ_DCATEG"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADJ'}				, {'X3_ORDEM'	,"06"},;
				{'X3_CAMPO'		, 'ADJ_DCATEG'}			, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 30}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Descricao"}		, {'X3_TITSPA'	, "Descricao"},;
				{'X3_TITENG'	, "Descricao"}		, {'X3_DESCRIC'	, "Descricao da Categoria"},;
				{'X3_DESCSPA'	, "Descricao da Categoria"}	, {'X3_DESCENG'	, "Descricao da Categoria"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ""},;
				{'X3_USADO'		, X3_USADO_EMUSO}	, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}				, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "–€"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "V"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
	
	aPHelpPor := {"Descricao do produto"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADJ_DCATEG",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADJ_PROD"))
cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADJ'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'ADJ_PROD'}			, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 15}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Produto"}			, {'X3_TITSPA'	, "Produto"},;
				{'X3_TITENG'	, "Produto"}			, {'X3_DESCRIC'	, "Codigo do Produto"},;
				{'X3_DESCSPA'	, "Codigo do Produto"}	, {'X3_DESCENG'	, "Codigo do Produto"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, "Ft300Prod()"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, "SB1"}				, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "ƒ€"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, "S"}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, ""}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
	aPHelpPor := {"Código do produto"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADJ_PROD",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADJ_DPROD"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADJ'}				, {'X3_ORDEM'	,"08"},;
				{'X3_CAMPO'		, 'ADJ_DPROD'}			, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 30}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Descricao"}			, {'X3_TITSPA'	, "Descricao"},;
				{'X3_TITENG'	, "Descricao"}		, {'X3_DESCRIC'	, "Descricao do Produto"},;
				{'X3_DESCSPA'	, "Descricao do Produto"}	, {'X3_DESCENG'	, "Descricao do Produto"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ""},;
				{'X3_USADO'		, X3_USADO_EMUSO}	, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}				, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "–€"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "V"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
	aPHelpPor := {"Descricao do produto"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADJ_DPROD",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADJ_QUANT"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADJ'}				, {'X3_ORDEM'	,"09"},;
				{'X3_CAMPO'		, 'ADJ_QUANT'}			, {'X3_TIPO'	, 'N'},;
				{'X3_TAMANHO'	, 09}					, {'X3_DECIMAL'	, 2},;
				{'X3_TITULO'	, "Quantidade"}			, {'X3_TITSPA'	, "Quantidade"},;
				{'X3_TITENG'	, "Quantidade"}			, {'X3_DESCRIC'	, "Quantidade"},;
				{'X3_DESCSPA'	, "Quantidade"}			, {'X3_DESCENG'	, "Quantidade"},;
				{'X3_PICTURE'	, "@E 999999.99"}		, {'X3_VALID'	, "Ft300Total()"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "’A"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, "Positivo()"}			, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
	aPHelpPor := {"Quantidade"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADJ_QUANT",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADJ_PRUNIT"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADJ'}				, {'X3_ORDEM'	,"10"},;
				{'X3_CAMPO'		, 'ADJ_PRUNIT'}			, {'X3_TIPO'	, 'N'},;
				{'X3_TAMANHO'	, 11}					, {'X3_DECIMAL'	, 2},;
				{'X3_TITULO'	, "Preco Unitario"}		, {'X3_TITSPA'	, "Preco Unitario"},;
				{'X3_TITENG'	, "Preco Unitario"}		, {'X3_DESCRIC'	, "Preco Unitario"},;
				{'X3_DESCSPA'	, "Preco Unitario"}	, {'X3_DESCENG'	, "Preco Unitario"},;
				{'X3_PICTURE'	, "@E 999999.99"}					, {'X3_VALID'	, "Ft300Total()"},;
				{'X3_USADO'		, X3_USADO_EMUSO}	, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}				, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "’A"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, "Positivo()"}			, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
	aPHelpPor := {"Preco Unitario"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADJ_PRUNIT",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADJ_VALOR"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADJ'}				, {'X3_ORDEM'	,"11"},;
				{'X3_CAMPO'		, 'ADJ_VALOR'}			, {'X3_TIPO'	, 'N'},;
				{'X3_TAMANHO'	, 12}					, {'X3_DECIMAL'	, 2},;
				{'X3_TITULO'	, "Valor Total"}		, {'X3_TITSPA'	, "Valor Total"},;
				{'X3_TITENG'	, "Valor Total"}		, {'X3_DESCRIC'	, "Valor Total"},;
				{'X3_DESCSPA'	, "Valor Total"}		, {'X3_DESCENG'	, "Valor Total"},;
				{'X3_PICTURE'	, "@E 999,999,999.99"}	, {'X3_VALID'	, "Ft300Total()"},;
				{'X3_USADO'		, X3_USADO_EMUSO}	, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}				, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "’A"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, "Positivo()"}			, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
	aPHelpPor := {"Valor Total"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADJ_VALOR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADJ_PROPOS"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADJ'}				, {'X3_ORDEM'	,"12"},;
				{'X3_CAMPO'		, 'ADJ_PROPOS'}			, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "No.Proposta"}		, {'X3_TITSPA'	, "No.Proposta"},;
				{'X3_TITENG'	, "No.Proposta"}		, {'X3_DESCRIC'	, "Numero da Proposta"},;
				{'X3_DESCSPA'	, "Numero da Proposta"}	, {'X3_DESCENG'	, "Numero da Proposta"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ""},;
				{'X3_USADO'		, X3_USADO_NAOALTERA}	, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}				, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "’A"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
	aPHelpPor := {"Numero da Proposta"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADJ_PROPOS",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADJ_NUMORC"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADJ'}				, {'X3_ORDEM'	,"13"},;
				{'X3_CAMPO'		, 'ADJ_NUMORC'}			, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "No.Orcamento"}		, {'X3_TITSPA'	, "No.Orcamento"},;
				{'X3_TITENG'	, "No.Orcamento"}		, {'X3_DESCRIC'	, "Numero do Orcamento"},;
				{'X3_DESCSPA'	, "Numero do Orcamento"}	, {'X3_DESCENG'	, "Numero do Orcamento"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ""},;
				{'X3_USADO'		, X3_USADO_NAOALTERA}	, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}				, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "’A"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

	aPHelpPor := {"Numero do Orcamento"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADJ_NUMORC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADJ_ITEM"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADJ'}				, {'X3_ORDEM'	,"14"},;
				{'X3_CAMPO'		, 'ADJ_ITEM'}			, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 03}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Item"}		, {'X3_TITSPA'	, "Item"},;
				{'X3_TITENG'	, "Item"}		, {'X3_DESCRIC'	, "Numero do Item"},;
				{'X3_DESCSPA'	, "Numero do Item"}	, {'X3_DESCENG'	, "Numero do Item"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ""},;
				{'X3_USADO'		, X3_USADO_NAOALTERA}	, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}				, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "’A"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
	aPHelpPor := {"Item"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADJ_ITEM",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

SX3->(DbSetOrder(2))		   
If !SX3->(DbSeek("AD1_TABELA"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AD1'}				, {'X3_ORDEM'	,"38"},;
				{'X3_CAMPO'		, 'AD1_TABELA'}			, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 03}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Tabela"}				, {'X3_TITSPA'	, "Tabela"},;
				{'X3_TITENG'	, "Tabela"}				, {'X3_DESCRIC'	, "Codigo da Tabela de Preco"},;
				{'X3_DESCSPA'	, "Codigo da Tabela de Preco"}	, {'X3_DESCENG'	, "Codigo da Tabela de Preco"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, "Vazio() .Or. ExistCpo('DA0')"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, "DA0"},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "’A"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, "S"}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, ""}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
	aPHelpPor := {"Tabela de preco."}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PAD1_TABELA",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf                                                         

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("AD1_PROPOS"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AD1'}				, {'X3_ORDEM'	,"41"},;
				{'X3_CAMPO'		, 'AD1_PROPOS'}			, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Proposta"}		, {'X3_TITSPA'	, "Proposta"},;
				{'X3_TITENG'	, "Proposta"}		, {'X3_DESCRIC'	, "Proposta"},;
				{'X3_DESCSPA'	, "Proposta"}	, {'X3_DESCENG'	, "Proposta"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ""},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}	, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}				, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "’A"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, ""}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
	
	aPHelpPor := {"Numero da propsota"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PAD1_PROPOS",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf                                                         

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("AD1_DTPFIM"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AD1'}				, {'X3_ORDEM'	,"39"},;
				{'X3_CAMPO'		, 'AD1_DTPFIM'}			, {'X3_TIPO'	, 'D'},;
				{'X3_TAMANHO'	, 08}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Dt Prev. Fim"}		, {'X3_TITSPA'	, "Dt Prev. Fim"},;
				{'X3_TITENG'	, "Dt Prev. Fim"}		, {'X3_DESCRIC'	, "Dt Prev. Fim - Forecast"},;
				{'X3_DESCSPA'	, "Dt Prev. Fim - Forecast"}	, {'X3_DESCENG'	, "Dt Prev. Fim - Forecast"},;
				{'X3_PICTURE'	, "99/99/99"}					, {'X3_VALID'	, "M->AD1_DTPFIM >= DDATABASE"},;
				{'X3_USADO'		, X3_USADO_EMUSO}	, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}				, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "’A"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, ""}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
	aPHelpPor := {"Previsão de Termino da oportunidade","Será considerada no Forecast"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PAD1_DTPFIM",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("AD1_REGSLA"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AD1'}				, {'X3_ORDEM'	,"40"},;
				{'X3_CAMPO'		, 'AD1_REGSLA'}			, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Registro SLA"}		, {'X3_TITSPA'	, "Registro SLA"},;
				{'X3_TITENG'	, "Registro SLA"}		, {'X3_DESCRIC'	, "Registro ID do SLA"},;
				{'X3_DESCSPA'	, "Registro ID do SLA"}	, {'X3_DESCENG'	, "Registro ID do SLA"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ""},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}	, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}				, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "’A"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, ""}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
	aPHelpPor := {"Registro (ID) que é referente ao controle de SLA"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PAD1_REGSLA",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("AD1_FEELIN"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AD1'}				, {'X3_ORDEM'	,"48"},;
				{'X3_CAMPO'		, 'AD1_FEELIN'}			, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 01}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Feeling"}		, {'X3_TITSPA'	, "Feeling"},;
				{'X3_TITENG'	, "Feeling"}		, {'X3_DESCRIC'	, "Feeling do Executivo."},;
				{'X3_DESCSPA'	, "Feeling do Executivo."}	, {'X3_DESCENG'	, "Feeling do Executivo."},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, "Pertence('123')"},;
				{'X3_USADO'		, X3_USADO_EMUSO}	, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}				, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, "1=30%;2=60%;3=90%"},;
				{'X3_CBOXSPA'	, "1=30%;2=60%;3=90%"}	, {'X3_CBOXENG'	, "1=30%;2=60%;3=90%"},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

	aPHelpPor := {" Feeling do Executivo  "}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PAD1_FEELIN",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)		
EndIf

SX3->(DbSetOrder(2))
If SX3->(DbSeek("AD2_VEND"))
	AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AD2'},{'X3_CAMPO'	, 'AD2_VEND'}	, {'X3_VALID'	,"ExistCpo('SA3').AND.ExistChav('AD2',M->AD1_NROPOR+M->AD2_VEND) .AND. FT300ALTTV()"}})
	
EndIf

SX3->(DbSetOrder(1))
SX3->(dbSeek("AD2"))
While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "AD2" 
	cOrdem := SX3->X3_ORDEM     
	SX3->(dbSkip())
EndDo 

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("AD2_PERC"))
cOrdem	:= Val(RetAsc(SX3->X3_ORDEM,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AD2'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'AD2_PERC'}			, {'X3_TIPO'	, 'N'},;
				{'X3_TAMANHO'	, 03}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "% Particip."}		, {'X3_TITSPA'	, "% Particip."},;
				{'X3_TITENG'	, "% Particip."}		, {'X3_DESCRIC'	, "% Participacao"},;
				{'X3_DESCSPA'	, "% Participacao"}	, {'X3_DESCENG'	, "% Participacao"},;
				{'X3_PICTURE'	, "999"}				, {'X3_VALID'	, "( M->AD2_PERC >= 0 .AND. M->AD2_PERC <= 100 ) .AND. FT300ALTTV()"},;
				{'X3_USADO'		, X3_USADO_EMUSO}	, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}				, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "’A"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

	aPHelpPor := 	{"Percentual de Participacao no Time      ",;
					 "de Vendas.                              "}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PAD2_PERC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
	
Else
	AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AD2'} ,{'X3_CAMPO'	, 'AD2_PERC'} , {'X3_VALID'	,"( M->AD2_PERC >= 0 .AND. M->AD2_PERC <= 100 ) .AND. FT300ALTTV()"}})
EndIf


If !SX3->(DbSeek("AD2_CODCAR"))
cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AD2'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'AD2_CODCAR'}			, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Codigo Cargo"}		, {'X3_TITSPA'	, "Codigo Cargo"},;
				{'X3_TITENG'	, "Codigo Cargo"}		, {'X3_DESCRIC'	, "Codigo do Cargo"},;
				{'X3_DESCSPA'	, "Codigo do Cargo"}	, {'X3_DESCENG'	, "Codigo do Cargo"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, "ExistCpo('SUM')"},;
				{'X3_USADO'		, X3_USADO_EMUSO}	, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, "SUM"}				, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "ƒ€"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
	aPHelpPor := {"Codigo do Cargo do vendedor."}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PAD2_CODCAR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf                                                         

SX3->(dbSetOrder(1))
SX3->(dbSeek("AD6"))
While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "AD6" 
	cOrdem := SX3->X3_ORDEM     
	SX3->(dbSkip())
EndDo 
cOrdem	:= Val(RetAsc(SX3->X3_ORDEM,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)

SX3->(dbSetOrder(2))
If !SX3->(DbSeek("AD5_PROSPE"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AD5'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'AD5_PROSPE'}			, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Prospect"}		, {'X3_TITSPA'	, "Prospect"},;
				{'X3_TITENG'	, "Prospect"}		, {'X3_DESCRIC'	, "Prospect"},;
				{'X3_DESCSPA'	, "Prospect"}	, {'X3_DESCENG'	, "Prospect"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, "Ft310Prosp(M->AD5_PROSPE)"},;
				{'X3_USADO'		, X3_USADO_EMUSO}	, {'X3_RELACAO'	, "SUS"},;
				{'X3_F3'		, ""}				, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "–€"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, "S"}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

	aPHelpPor := {"Codigo do prospect"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PAD5_PROSPE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
	
EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("AD5_LOJPRO"))
cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AD5'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'AD5_LOJPRO'}			, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 02}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Loja Prosp."}		, {'X3_TITSPA'	, "Loja Prosp."},;
				{'X3_TITENG'	, "Loja Prosp."}		, {'X3_DESCRIC'	, "Loja do Prospect"},;
				{'X3_DESCSPA'	, "Loja do Prospect"}	, {'X3_DESCENG'	, "Loja do Prospect"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, "Ft310Prosp(M->AD5_PROSPE,M->AD5_LOJPRO)"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "–€"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, "S"}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

	aPHelpPor := {"Loja do prospect"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PAD5_LOJPRO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
	
EndIf
         
If SX3->(DbSeek("AD5_NROPOR"))
	AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AD5'},	{'X3_CAMPO'	, 'AD5_NROPOR'} 	, {'X3_VALID'	,"Ft310Oport()"}})

EndIf

SX3->(dbSetOrder(1))
SX3->(dbSeek("SCJ"))
While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SCJ" 
	cOrdem := SX3->X3_ORDEM     
	SX3->(dbSkip())
EndDo 
cOrdem	:= Val(RetAsc(SX3->X3_ORDEM,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("CJ_PROSPE"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SCJ'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'CJ_PROSPE'}			, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Prospect"}		, {'X3_TITSPA'	, "Prospect"},;
				{'X3_TITENG'	, "Prospect"}		, {'X3_DESCRIC'	, "Prospect"},;
				{'X3_DESCSPA'	, "Prospect"}	, {'X3_DESCENG'	, "Prospect"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, "MT415Pros()"},;
				{'X3_USADO'		, X3_USADO_EMUSO}	, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, "SUS"}				, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, "S"}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
	aPHelpPor := {"Codigo do Prospect"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PCJ_PROSPE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)	

EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("CJ_LOJPRO"))
cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SCJ'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'CJ_LOJPRO'}			, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 02}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Loja Prosp."}		, {'X3_TITSPA'	, "Loja Prosp."},;
				{'X3_TITENG'	, "Loja Prosp."}		, {'X3_DESCRIC'	, "Loja Prosp."},;
				{'X3_DESCSPA'	, "Loja Prosp."}	, {'X3_DESCENG'	, "Loja Prosp."},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, "MT415Pros()"},;
				{'X3_USADO'		, X3_USADO_EMUSO}	, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}				, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
	aPHelpPor := {"Loja do Prospect"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PCJ_LOJPRO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)	

EndIf         

SX3->(dbSetOrder(1))
SX3->(dbSeek("SCK"))
While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SCK" 
	cOrdem := SX3->X3_ORDEM     
	SX3->(dbSkip())
EndDo   
cOrdem	:= Val(RetAsc(SX3->X3_ORDEM,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("CK_PROSPE"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SCK'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'CK_PROSPE'}			, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Prospect"}		, {'X3_TITSPA'	, "Prospect"},;
				{'X3_TITENG'	, "Prospect"}		, {'X3_DESCRIC'	, "Prospect"},;
				{'X3_DESCSPA'	, "Prospect"}	, {'X3_DESCENG'	, "Prospect"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ""},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}	, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}				, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

	aPHelpPor := {"Codigo do Prospect"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PCK_PROSPE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)	

EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("CK_LOJPRO"))
cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SCK'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'CK_LOJPRO'}			, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 02}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Loja Prosp."}		, {'X3_TITSPA'	, "Loja Prosp."},;
				{'X3_TITENG'	, "Loja Prosp."}		, {'X3_DESCRIC'	, "Loja Prosp."},;
				{'X3_DESCSPA'	, "Loja Prosp."}	, {'X3_DESCENG'	, "Loja Prosp."},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ""},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}	, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}				, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
	
	aPHelpPor := {"Loja do Prospect"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PCK_LOJPRO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)	

EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("CK_NORCPMS"))
cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SCK'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'CK_NORCPMS'}			, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 10}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "No. Orc. PMS"}		, {'X3_TITSPA'	, "No. Orc. PMS"},;
				{'X3_TITENG'	, "No. Orc. PMS"}		, {'X3_DESCRIC'	, "Numero Orcamento do PMS"},;
				{'X3_DESCSPA'	, "Numero Orcamento do PMS"}	, {'X3_DESCENG'	, "Numero Orcamento do PMS"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ""},;
				{'X3_USADO'		, X3_USADO_NAOALTERA}	, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}				, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
	aPHelpPor := {"Loja do Prospect"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PCK_LOJPRO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)	

EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("CK_PROPOST"))
cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SCK'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'CK_PROPOST'}			, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "No.Proposta"}		, {'X3_TITSPA'	, "No.Proposta"},;
				{'X3_TITENG'	, "No.Proposta"}		, {'X3_DESCRIC'	, "Proposta Comercial"},;
				{'X3_DESCSPA'	, "Proposta Comercial"}	, {'X3_DESCENG'	, "Proposta Comercial"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ""},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}	, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}				, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
	aPHelpPor := {"Proposta comercial"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PCK_PROPOST",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)	

EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("CK_ITEMPRO"))
cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SCK'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'CK_ITEMPRO'}			, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 02}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Item Propost"}		, {'X3_TITSPA'	, "Item Propost"},;
				{'X3_TITENG'	, "Item Propost"}		, {'X3_DESCRIC'	, "Item da Proposta"},;
				{'X3_DESCSPA'	, "Item da Proposta"}	, {'X3_DESCENG'	, "Item da Proposta"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ""},;
				{'X3_USADO'		, X3_USADO_NAOALTERA}	, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}				, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
	aPHelpPor := {"Item da Proposta"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PCK_ITEMPRO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)	

EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("CK_DT1VEN"))
cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SCK'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'CK_DT1VEN'}			, {'X3_TIPO'	, 'D'},;
				{'X3_TAMANHO'	, 08}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "1o.Vencto.  "}		, {'X3_TITSPA'	, "1o.Vencto.  "},;
				{'X3_TITENG'	, "1o.Vencto.  "}		, {'X3_DESCRIC'	, "Primeiro Vencimento"},;
				{'X3_DESCSPA'	, "Primeiro Vencimento"}	, {'X3_DESCENG'	, "Primeiro Vencimento"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ""},;
				{'X3_USADO'		, X3_USADO_EMUSO}	, {'X3_RELACAO'	, "DDATABASE"},;
				{'X3_F3'		, ""}				, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
	aPHelpPor := {"Primeiro Vencimento"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PCK_DT1VEN",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)	

EndIf

SX3->(dbSetOrder(1))
SX3->(dbSeek("SU5"))
While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SU5" 
	cOrdem := SX3->X3_ORDEM     
	SX3->(dbSkip())
EndDo   
cOrdem	:= Val(RetAsc(SX3->X3_ORDEM,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
 
SX3->(dbSetOrder(2))
If !SX3->(DbSeek("U5_PAIS"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SU5'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'U5_PAIS'}			, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 03}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "País"}		, {'X3_TITSPA'	, "País"},;
				{'X3_TITENG'	, "País"}		, {'X3_DESCRIC'	, "País do Contato"},;
				{'X3_DESCSPA'	, "País do Contato"}	, {'X3_DESCENG'	, "País do Contato"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, "Vazio() .OR. ExistCpo('SYA',M->U5_PAIS)"},;
				{'X3_USADO'		, X3_USADO_EMUSO}	, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, "SYA"}				, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
	aPHelpPor := {"País do Contato"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PU5_PAIS",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)		
EndIf

dbSetOrder(2)
If dbSeek("AC6_OBJETI") .And. SX3->X3_TAMANHO > 254 
	AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AC6'}			,{'X3_CAMPO'		, 'AC6_OBJETI'},;
					{'X3_TAMANHO'	,254}})	
EndIF

If dbSeek("ACH_OBS") .And. SX3->X3_TAMANHO > 254 
	AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ACH'}			,{'X3_CAMPO'		, 'ACH_OBS'},;
					{'X3_TAMANHO'	,254}})	
EndIF

If dbSeek("U4_ATTACH") .And. SX3->X3_TAMANHO > 254 
	AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SU4'}			,{'X3_CAMPO'		, 'U4_ATTACH'},;
					{'X3_TAMANHO'	,254}})	
EndIF

If dbSeek("UO_OBJETIV") .And. SX3->X3_TAMANHO > 254 
	AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SUO'}			,{'X3_CAMPO'		, 'UO_OBJETIV'},;
					{'X3_TAMANHO'	,254}})				
EndIF

If dbSeek("UP_DESC") .And. SX3->X3_TAMANHO > 254 
	AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SUP_DESC'}			,{'X3_CAMPO'		, 'UP_DESC'},;
					{'X3_TAMANHO'	,254}})			
EndIF

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SUQ'}				, {'X3_ORDEM'	,'14'},;
				{'X3_CAMPO'		, 'UQ_COMPART'}			, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 01}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Compartilhar"}		, {'X3_TITSPA'	, "Compartilhar"},;
				{'X3_TITENG'	, "Compartilhar"}		, {'X3_DESCRIC'	, "País do Contato"},;
				{'X3_DESCSPA'	, "Define se o chamado será compartilhado com outras áreas"}	, {'X3_DESCENG'	, "Define se o chamado será compartilhado com outras áreas"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ""},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, "1=Sim;2=Não;3=Pergunte"},;
				{'X3_CBOXSPA'	, "1=Sim;2=Não;3=Pergunte"}					, {'X3_CBOXENG'	, "1=Sim;2=Não;3=Pergunte"},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SUQ'}				, {'X3_ORDEM'	,'15'},;
				{'X3_CAMPO'		, 'UQ_COMPSU0'}			, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 254}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Sel Grupos"}		, {'X3_TITSPA'	, "Sel Grupos"},;
				{'X3_TITENG'	, "Sel Grupos"}		, {'X3_DESCRIC'	, "Lista de Grupos de Atendimento selecionados"},;
				{'X3_DESCSPA'	, "Lista de Grupos de Atendimento selecionados"}	, {'X3_DESCENG'	, "Lista de Grupos de Atendimento selecionados"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ""},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}	, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, "S"}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SUQ'}				, {'X3_ORDEM'	,'16'},;
				{'X3_CAMPO'		, 'UQ_SELSU0'}			, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 05}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Equipes"}		, {'X3_TITSPA'	, "Equipes"},;
				{'X3_TITENG'	, "Equipes"}	, {'X3_DESCRIC'	, "Lista de equipes selecionadas para compartilhar"},;
				{'X3_DESCSPA'	, "Lista de equipes selecionadas para compartilhar"}	, {'X3_DESCENG'	, "Lista de equipes selecionadas para compartilhar"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ""},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, "TMK004"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, "S"}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, "M->UQ_COMPART=='1' .OR. M->UQ_COMPART=='3'"},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,'55'},;
				{'X3_CAMPO'		, 'ADE_CHORIG'}			, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Ch Original"}			, {'X3_TITSPA'	, "Ch Original"},;
				{'X3_TITENG'	, "Ch Original"}		, {'X3_DESCRIC'	, "Chamado gerado originalmente"},;
				{'X3_DESCSPA'	, "Chamado gerado originalmente"}	, {'X3_DESCENG'	, "Chamado gerado originalmente"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ""},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SK5'}				, {'X3_ORDEM'	,'20'},;
				{'X3_CAMPO'		, 'K5_PAUSED'}			, {'X3_TIPO'	, 'L'},;
				{'X3_TAMANHO'	, 01}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Pausado?"}			, {'X3_TITSPA'	, "Pausado?"},;
				{'X3_TITENG'	, "Pausado?"}		, {'X3_DESCRIC'	, "Se o registro está pausado"},;
				{'X3_DESCSPA'	, "Se o registro está pausado"}	, {'X3_DESCENG'	, "Se o registro está pausado"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ""},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})            

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SK5'}				, {'X3_ORDEM'	,'21'},;
				{'X3_CAMPO'		, 'K5_PAUSEDT'}			, {'X3_TIPO'	, 'N'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 2},;
				{'X3_TITULO'	, "Tempo pausa"}			, {'X3_TITSPA'	, "Tempo pausa"},;
				{'X3_TITENG'	, "Tempo pausa"}		, {'X3_DESCRIC'	, "Tempo de pausa Hora/Min."},;
				{'X3_DESCSPA'	, "Tempo de pausa Hora/Min."}	, {'X3_DESCENG'	, "Tempo de pausa Hora/Min."},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ""},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})	

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SU0'}				, {'X3_ORDEM'	,'40'},;
				{'X3_CAMPO'		, 'U0_GRPSUP'}			, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 02}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Gp Superior"}			, {'X3_TITSPA'	, "Gp Superior"},;
				{'X3_TITENG'	, "Gp Superior"}		, {'X3_DESCRIC'	, "Define o Grupo de Atendimento superior"},;
				{'X3_DESCSPA'	, "Define o Grupo de Atendimento superior"}	, {'X3_DESCENG'	, "Define o Grupo de Atendimento superior"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, "ExistCpo('SU0') .AND. M->U0_CODIGO <> M->U0_GRPSUP"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, "SU0"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, "S"}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, "8"}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
				
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SU0'}				, {'X3_ORDEM'	,'41'},;
				{'X3_CAMPO'		, 'U0_DESCSUP'}			, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 15}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Nome"}				, {'X3_TITSPA'	, "Nome"},;
				{'X3_TITENG'	, "Nome"}				, {'X3_DESCRIC'	, "Nome do Grupo de Atendimento superior"},;
				{'X3_DESCSPA'	, "Nome do Grupo de Atendimento superior"}	, {'X3_DESCENG'	, "Nome do Grupo de Atendimento superior"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, "ExistCpo('SU0') .AND. M->U0_CODIGO <> M->U0_GRPSUP"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, "IF(!INCLUI,Posicione('SU0', 1, xFilial('SU0')+M->U0_GRPSUP, 'U0_NOME'),'')"},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, "S"}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "V"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, "8"}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})


dbSetOrder(2)      
If dbSeek("U9_ACAOSLA")
	AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SU9'}			,{'X3_CAMPO'		, 'U9_ACAOSLA'},;
					{'X3_CBOX'		,'0=Nenhuma;1=Iniciar;2=Finalizar;3=Atualizar;4=Pausar'},;
					{'X3_CBOXSPA'	,'0=Nenhuma;1=Iniciar;2=Finalizar;3=Atualizar;4=Pausar'},;
					{'X3_CBOXENG'	,'0=Nenhuma;1=Iniciar;2=Finalizar;3=Atualizar;4=Pausar'};
					})	       

EndIf  


If SX3->(dbSeek("K5_PAUSEDT")) .And. SX3->X3_DECIMAL == 0
	AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SK5'}			,{'X3_CAMPO'		, 'K5_PAUSEDT'},;
					{'X3_DECIMAL'		,5}	})
					
EndIf 


AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SU0'}				, {'X3_ORDEM'	,'42'},;
				{'X3_CAMPO'		, 'U0_TURNO'}			, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 03}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Turno"}				, {'X3_TITSPA'	, "Turno"},;
				{'X3_TITENG'	, "Turno"}				, {'X3_DESCRIC'	, "Turno utilizado no SLA"},;
				{'X3_DESCSPA'	, "Turno utilizado no SLA"}	, {'X3_DESCENG'	, "Turno utilizado no SLA"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, "ExistCpo('SR6')"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, "SR6"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, "8"}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SK6'}				, {'X3_ORDEM'	,'12'},;
				{'X3_CAMPO'		, 'K6_TURNO'}			, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 03}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Turno"}				, {'X3_TITSPA'	, "Turno"},;
				{'X3_TITENG'	, "Turno"}				, {'X3_DESCRIC'	, "Turno utilizado no SLA"},;
				{'X3_DESCSPA'	, "Turno utilizado no SLA"}	, {'X3_DESCENG'	, "Turno utilizado no SLA"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, "ExistCpo('SR6')"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, "SR6"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

If SX3->(dbSeek("K9_HREXPIR")) .And. SX3->X3_DECIMAL == 0
	AAdd(aRetSX3, {	{'X3_ARQUIVO'		, 'SK9'}		,{'X3_CAMPO'		, 'K9_HREXPIR'},;
					{'X3_DECIMAL'		,5}				,{'X3_ORDEM' , '04'},;
					{'X3_TIPO'			, 'N'}			,{'X3_TAMANHO', 4},;
					{'X3_PICTURE'		, "@E " + Replicate("9", 4)}})
					
EndIf 		
		       
If SX3->(dbSeek("K9_HRPSEXP")) .And. SX3->X3_DECIMAL == 0
	AAdd(aRetSX3, {	{'X3_ARQUIVO'		, 'SK9'}		,{'X3_CAMPO'		, 'K9_HRPSEXP'},;
					{'X3_DECIMAL'		,5}				,{'X3_ORDEM' , '04'},;
					{'X3_TIPO'			, 'N'}			,{'X3_TAMANHO', 4},;
					{'X3_PICTURE'		, "@E " + Replicate("9", 4)}})
					
EndIf 			


AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SU0'}				, {'X3_ORDEM'	,'42'},;
				{'X3_CAMPO'		, 'U0_REABCHA'}			, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 01}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Reabre Cham"}		, {'X3_TITSPA'	, "Reabre Cham"},;
				{'X3_TITENG'	, "Reabre Cham"}		, {'X3_DESCRIC'	, "No dias reabertura"},;
				{'X3_DESCSPA'	, "No dias reabertura"}	, {'X3_DESCENG'	, "No dias reabertura"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ""},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, "S"}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, "1=Nao;2=1 dia;3=2 dias;4=4 dias;5=8 dias;6=15 dias;7=30 dias;8=Sempre"},;
				{'X3_CBOXSPA'	, "1=Nao;2=1 dia;3=2 dias;4=4 dias;5=8 dias;6=15 dias;7=30 dias;8=Sempre"}					, {'X3_CBOXENG'	, "1=Nao;2=1 dia;3=2 dias;4=4 dias;5=8 dias;6=15 dias;7=30 dias;8=Sempre"},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, "8"}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
/*
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADF'}				, {'X3_ORDEM'	,'15'},;
				{'X3_CAMPO'		, 'ADF_HORAF'}			, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 05}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Hora Fim"}			, {'X3_TITSPA'	, "Hora Fim"},;
				{'X3_TITENG'	, "Hora Fim"}			, {'X3_DESCRIC'	, "Hora que terminou o item"},;
				{'X3_DESCSPA'	, "Hora que terminou o item"}	, {'X3_DESCENG'	, "Hora que terminou o item"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ""},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
*/	
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,'35'},;
				{'X3_CAMPO'		, 'ADE_HREXPI'}			, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 05}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Hora SLA"}			, {'X3_TITSPA'	, "Hora SLA"},;
				{'X3_TITENG'	, "Hora SLA"}			, {'X3_DESCRIC'	, "Hora p/ expirar SLA"},;
				{'X3_DESCSPA'	, "Hora p/ expirar SLA"}	, {'X3_DESCENG'	, "Hora p/ expirar SLA"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ""},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKY'}				, {'X3_ORDEM'	,'12'},;
				{'X3_CAMPO'		, 'KY_ANEXA'}			, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 01}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Env Anexo?"}			, {'X3_TITSPA'	, "Env Anexo?"},;
				{'X3_TITENG'	, "Env Anexo?"}			, {'X3_DESCRIC'	, "Enviar anexo no email?"},;
				{'X3_DESCSPA'	, "Enviar anexo no email?"}	, {'X3_DESCENG'	, "Enviar anexo no email?"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ""},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, "1=Sim;2=Não"},;
				{'X3_CBOXSPA'	, "1=Sim;2=Não"}		, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, "1=Sim;2=Não"},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
	
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SU9'}				, {'X3_ORDEM'	,'11'},;
				{'X3_CAMPO'		, 'U9_VISIVEL'}			, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 01}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Visivel?"}			, {'X3_TITSPA'	, "Visivel?"},;
				{'X3_TITENG'	, "Visivel?"}			, {'X3_DESCRIC'	, "Visivel ao cliente?"},;
				{'X3_DESCSPA'	, "Visivel ao cliente?"}, {'X3_DESCENG'	, "Visivel ao cliente?"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ""},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, "1=Sim;2=Não"},;
				{'X3_CBOXSPA'	, "1=Sim;2=Não"}		, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, "1=Sim;2=Não"},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SK4'}				, {'X3_ORDEM'	,'07'},;
				{'X3_CAMPO'		, 'K4_BOUND'}			, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 01}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Ligacoes"}			, {'X3_TITSPA'	, "Ligacoes"},;
				{'X3_TITENG'	, "Ligacoes"}			, {'X3_DESCRIC'	, "Indica se esta conexao sera utilizado ativo/receptivo ou ambos"},;
				{'X3_DESCSPA'	, "Indica se esta conexao sera utilizado ativo/receptivo ou ambos"}, {'X3_DESCENG'	, "Indica se esta conexao sera utilizado ativo/receptivo ou ambos"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ""},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, "S"}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, "1=Receptivo;2=Ativo;3=Ambos"},;
				{'X3_CBOXSPA'	, "1=Receptivo;2=Ativo;3=Ambos"}		, {'X3_CBOXENG'	, "1=Receptivo;2=Ativo;3=Ambos"},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, "1=Sim;2=Não"},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})


AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AG8'}				, {'X3_ORDEM'	,'01'},;
				{'X3_CAMPO'		, 'AG8_FILIAL'}			, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, FWGETTAMFILIAL}		, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Filial"}				, {'X3_TITSPA'	, "Filial"},;
				{'X3_TITENG'	, "Filial"}				, {'X3_DESCRIC'	, "Filial do Sistema"},;
				{'X3_DESCSPA'	, "Filial do Sistema"}	, {'X3_DESCENG'	, "Filial do Sistema"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ""},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}	, {'X3_RELACAO'	, "Tk510JRelacao()"},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, ""},;
				{'X3_CONTEXT'	, ""}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AG8'}				, {'X3_ORDEM'	,'02'},;
				{'X3_CAMPO'		, 'AG8_COD'}			, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 08}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Codigo"}				, {'X3_TITSPA'	, "Codigo"},;
				{'X3_TITENG'	, "Codigo"}				, {'X3_DESCRIC'	, "Codigo da informacao"},;
				{'X3_DESCSPA'	, "Codigo da informacao"}	, {'X3_DESCENG'	, "Codigo da informacao"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, "Tk510JValid()"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "’A"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, "S"}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AG8'}				, {'X3_ORDEM'	,'03'},;
				{'X3_CAMPO'		, 'AG8_DESCRI'}			, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 200}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Descricao"}			, {'X3_TITSPA'	, "Descricao"},;
				{'X3_TITENG'	, "Descricao"}			, {'X3_DESCRIC'	, "Descrição da informacao"},;
				{'X3_DESCSPA'	, "Descrição da informacao"}	, {'X3_DESCENG'	, "Descrição da informacao"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ""},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, "Tk510JRetDesc(1"},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "’A"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, "S"}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "V"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AG8'}				, {'X3_ORDEM'	,'04'},;
				{'X3_CAMPO'		, 'AG8_TIPO'}			, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 01}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Tipo"}				, {'X3_TITSPA'	, "Tipo"},;
				{'X3_TITENG'	, "Tipo"}				, {'X3_DESCRIC'	, "Tipo da informacao"},;
				{'X3_DESCSPA'	, "Tipo da informacao"}	, {'X3_DESCENG'	, "Tipo da informacao"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ""},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, "Tk510JRetDesc(1"},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "’A"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, "S"}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
	
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AG8'}				, {'X3_ORDEM'	,'05'},;
				{'X3_CAMPO'		, 'AG8_ASSUNT'}			, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Assunto"}			, {'X3_TITSPA'	, "Assunto"},;
				{'X3_TITENG'	, "Assunto"}			, {'X3_DESCRIC'	, "Assunto selecionado"},;
				{'X3_DESCSPA'	, "Assunto selecionado"}, {'X3_DESCENG'	, "Assunto selecionado"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ""},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}	, {'X3_RELACAO'	, "Tk510JRetDesc(1"},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "’A"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, "S"}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

dbSetOrder(2)      
If dbSeek("ADE_CODCAM")
	AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}		,{'X3_VALID'	,'Tk510JValid(1)'},;
					{'X3_F3'		, 'TMK006'}		,{'X3_CAMPO'		, 'ADE_CODCAM'},;
					{'X3_INIBRW'		, "POSICIONE('SUO',1,XFILIAL('SUO') + M->ADE_CODCAM, 'UO_DESC')"}})
					
EndIf  
     
If dbSeek("ADE_CODSB1")
	AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}		,{'X3_VALID'	,'Tk510JValid(2)'},;
					{'X3_F3'		, 'TMK007'}		,{'X3_CAMPO'		, 'ADE_CODSB1'};
					})	
EndIf  

If dbSeek("ADE_CODCAT")
	AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}		, {'X3_VALID'	,'Tk510JValid(3)'},;
					{'X3_F3'		, 'TMK008'}		,{'X3_CAMPO'		, 'ADE_CODCAT'};
					})
EndIf  
   
If dbSeek("ADE_CODORI")
	AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}		, {'X3_VALID'	,'Tk510JValid(4)'},;
					{'X3_F3'		, 'TMK009'}		,{'X3_CAMPO'		, 'ADE_CODORI'};
					})	
EndIf  

    
If dbSeek("ADE_CODCAU")
	AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}		, {'X3_VALID'	,'Tk510JValid(5)'},;
					{'X3_F3'		, 'TMK010'}		,{'X3_CAMPO'		, 'ADE_CODCAU'};
					})
EndIf  

     
If dbSeek("ADE_CODEFE")	
	AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}		, {'X3_VALID'	,'Tk510JValid(6)'},;
					{'X3_F3'		, 'TMK011'}		,{'X3_CAMPO'		, 'ADE_CODEFE'};
					})
EndIf  
     
If dbSeek("ADE_ASSUNT") .AND. At("Tk510JVT1", SX3->X3_VALID) <= 0     
	AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}		, {'X3_VALID'	,AllTrim(SX3->X3_VALID) + " .AND. Tk510JVT1()"},;
					{'X3_CAMPO'		, 'ADE_ASSUNT'}})
EndIf  

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AG9'}				, {'X3_ORDEM'	,'01'},;
				{'X3_CAMPO'		, 'AG9_FILIAL'}			, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, FWGETTAMFILIAL}		, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Filial"}				, {'X3_TITSPA'	, "Filial"},;
				{'X3_TITENG'	, "Filial"}				, {'X3_DESCRIC'	, "Filial do Sistema"},;
				{'X3_DESCSPA'	, "Filial do Sistema"}, {'X3_DESCENG'	, "Filial do Sistema"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ""},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}	, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, "’A"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, ""},;
				{'X3_CONTEXT'	, ""}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AG9'}				, {'X3_ORDEM'	,'02'},;
				{'X3_CAMPO'		, 'AG9_CODSU7'}			, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Operador"}			, {'X3_TITSPA'	, "Operador"},;
				{'X3_TITENG'	, "Operador"}			, {'X3_DESCRIC'	, "Código do operador"},;
				{'X3_DESCSPA'	, "Código do operador"} , {'X3_DESCENG'	, "Código do operador"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ""},;
				{'X3_USADO'		, "€‚€€€€€€€€€€€€€"}	, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
			
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AG9'}				, {'X3_ORDEM'	,'03'},;
				{'X3_CAMPO'		, 'AG9_OPERAD'}			, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 40}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Operador"}			, {'X3_TITSPA'	, "Operador"},;
				{'X3_TITENG'	, "Operador"}			, {'X3_DESCRIC'	, "Nome do operador"},;
				{'X3_DESCSPA'	, "Nome do operador"} , {'X3_DESCENG'	, "Nome do operador"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ""},;
				{'X3_USADO'		, "€‚€€€€€€€€€€€€€"}	, {'X3_RELACAO'	, 'IF(!INCLUI,POSICIONE("SU7",1,XFILIAL("SU7") + AG9->AG9_CODSU7,"U7_NOME"),"")'},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AG9'}				, {'X3_ORDEM'	,'04'},;
				{'X3_CAMPO'		, 'AG9_CODSU0'}			, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 02}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Grupo"}				, {'X3_TITSPA'	, "Grupo"},;
				{'X3_TITENG'	, "Grupo"}				, {'X3_DESCRIC'	, "Grupo de atendimento"},;
				{'X3_DESCSPA'	, "Grupo de atendimento"} , {'X3_DESCENG'	, "Grupo de atendimento"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ""},;
				{'X3_USADO'		, "€‚€€€€€€€€€€€€€"}	, {'X3_RELACAO'	, 'IF(!INCLUI,POSICIONE("SU7",1,XFILIAL("SU7") + AG9->AG9_CODSU7,"U7_NOME"),"")'},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
			
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AG9'}				, {'X3_ORDEM'	,'05'},;
				{'X3_CAMPO'		, 'AG9_GRUPO'}			, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 15}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Grupo"}				, {'X3_TITSPA'	, "Grupo"},;
				{'X3_TITENG'	, "Grupo"}				, {'X3_DESCRIC'	, "Descrição do grupo"},;
				{'X3_DESCSPA'	, "Descrição do grupo"} , {'X3_DESCENG'	, "Descrição do grupo"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ""},;
				{'X3_USADO'		, "€€€€€€€€€€€€€€ "}	, {'X3_RELACAO'	, 'IF(!INCLUI,POSICIONE("SU0",1,XFILIAL("SU0") + AG9->AG9_CODSU0,"U0_NOME"),"")'},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "V"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

dbSetOrder(2)  
If DbSeek( "U7_POSTO" )
	AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SU7'}		, {'X3_CAMPO'		, 'U7_POSTO'},;
					{'X3_VISUAL'	,'V'};
					})
EndIf			
  
If dbSeek("ADE_CODCAM")
	AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}		, {'X3_CAMPO'		, 'ADE_CODCAM'},;
					{'X3_VALID'	,'Tk510JValid(1)'}	, {'X3_F3'			, 'TMK006'};
					})
EndIf  
    
If dbSeek("ADE_CODSB1")
	AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}		, {'X3_CAMPO'		, 'ADE_CODSB1'},;
					{'X3_VALID'	,'Tk510JValid(2)'}	, {'X3_F3'			, 'TMK007'};
					})
EndIf  

If dbSeek("ADE_CODCAT")
	AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}		, {'X3_CAMPO'		, 'ADE_CODCAT'},;
					{'X3_VALID'	,'Tk510JValid(3)'}	, {'X3_F3'			, 'TMK008'};
					})
EndIf  
    
If dbSeek("ADE_CODORI")
	AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}		, {'X3_CAMPO'		, 'ADE_CODORI'},;
					{'X3_VALID'	,'Tk510JValid(4)'}	, {'X3_F3'			, 'TMK009'};
					})
EndIf  
   
If dbSeek("ADE_CODCAU")
	AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}		, {'X3_CAMPO'		, 'ADE_CODCAU'},;
					{'X3_VALID'	,'Tk510JValid(5)'}	, {'X3_F3'			, 'TMK010'};
					})
EndIf  

If dbSeek("ADE_CODEFE")      
	AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}		, {'X3_CAMPO'		, 'ADE_CODEFE'},;
					{'X3_VALID'	,'Tk510JValid(6)'}	, {'X3_F3'			, 'TMK011'};
					})	
EndIf  
    
If dbSeek("ADE_ASSUNT") .AND. At("Tk510JVT1", SX3->X3_VALID) <= 0   
	AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}		, {'X3_CAMPO'		, 'ADE_ASSUNT'},;
					{'X3_VALID'	,AllTrim(SX3->X3_VALID) + " .AND. Tk510JVT1()"};
					})	
EndIf  

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SA1'}				, {'X3_ORDEM'	,'L9'},;
				{'X3_CAMPO'		, 'A1_TIPPRFL'}			, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 01}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Tipo Perfil"}		, {'X3_TITSPA'	, "Tipo Perfil"},;
				{'X3_TITENG'	, "Tipo Perfil"}		, {'X3_DESCRIC'	, "Tipo de Perfil do cliente"},;
				{'X3_DESCSPA'	, "Tipo de Perfil do cliente"} , {'X3_DESCENG'	, "Tipo de Perfil do cliente"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ""},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "V"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, "1=Perfil 1;2=Perfil 2;3=Perfil 3;4=Perfil 4;5=Perfil 5;6=Perfil 6"},;
				{'X3_CBOXSPA'	, "1=Perfil 1;2=Perfil 2;3=Perfil 3;4=Perfil 4;5=Perfil 5;6=Perfil 6"}					, {'X3_CBOXENG'	, "1=Perfil 1;2=Perfil 2;3=Perfil 3;4=Perfil 4;5=Perfil 5;6=Perfil 6"},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SA1'}				, {'X3_ORDEM'	,'M0'},;
				{'X3_CAMPO'		, 'A1_PRF_VLD'}			, {'X3_TIPO'	, 'D'},;
				{'X3_TAMANHO'	, 08}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Data Perfil"}		, {'X3_TITSPA'	, "Data Perfil"},;
				{'X3_TITENG'	, "Data Perfil"}		, {'X3_DESCRIC'	, "Data de validade do Perfil"},;
				{'X3_DESCSPA'	, "Data de validade do Perfil"} , {'X3_DESCENG'	, "Data de validade do Perfil"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ""},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
			
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SA1'}				, {'X3_ORDEM'	,'M1'},;
				{'X3_CAMPO'		, 'A1_PRF_COD'}			, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Memo Perfil"}		, {'X3_TITSPA'	, "Memo Perfil"},;
				{'X3_TITENG'	, "Memo Perfil"}		, {'X3_DESCRIC'	, "Codigo do campo memo de Perfil"},;
				{'X3_DESCSPA'	, "Codigo do campo memo de Perfil"} , {'X3_DESCENG'	, "Codigo do campo memo de Perfil"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ""},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}	, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SA1'}				, {'X3_ORDEM'	,'M2'},;
				{'X3_CAMPO'		, 'A1_PRF_OBS'}			, {'X3_TIPO'	, 'M'},;
				{'X3_TAMANHO'	, 80}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Obs. Perfil"}		, {'X3_TITSPA'	, "Memo Perfil"},;
				{'X3_TITENG'	, "Obs. Perfil"}		, {'X3_DESCRIC'	, "Observacao do Perfil do cliente"},;
				{'X3_DESCSPA'	, "Observacao do Perfil do cliente"} , {'X3_DESCENG'	, "Observacao do Perfil do cliente"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ""},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, 'E_MSMM(SA1->A1_PRF_COD,80)'},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "V"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

SX3->(dbSetOrder(1))
SX3->(dbSeek("ADE"))
While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "ADE" 
	cOrdem := SX3->X3_ORDEM     
	SX3->(dbSkip())
EndDo 
cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
				
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'ADE_TIPPRF'}			, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 30}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Perfil"}		, {'X3_TITSPA'	, "Perfil"},;
				{'X3_TITENG'	, "Perfil"}		, {'X3_DESCRIC'	, "Tipo do Perfil do cliente"},;
				{'X3_DESCSPA'	, "Tipo do Perfil do cliente"} , {'X3_DESCENG'	, "Tipo do Perfil do cliente"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ""},;
				{'X3_USADO'		, X3_USADO_NAOALTERA}		, {'X3_RELACAO'	, "IF(!INCLUI,Tk510PrfDesc(ADE->ADE_ENTIDA, ADE->ADE_CHAVE),'')"},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "V"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, "Tk510PrfDesc(ADE->ADE_ENTIDA, ADE->ADE_CHAVE)"}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
	
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADF'}				, {'X3_ORDEM'	,'18'},;
				{'X3_CAMPO'		, 'ADF_CODSKW'}			, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Cod.Workflow"}		, {'X3_TITSPA'	, "Cod.Workflow"},;
				{'X3_TITENG'	, "Cod.Workflow"}		, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""} 					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ""},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}	, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}}) 				
				
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AGA'}				, {'X3_ORDEM'	,'01'},;
				{'X3_CAMPO'		, 'AGA_FILIAL'}			, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, FWGETTAMFILIAL}		, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Filial"}				, {'X3_TITSPA'	, "Filial"},;
				{'X3_TITENG'	, "Filial"}				, {'X3_DESCRIC'	, "Filial"},;
				{'X3_DESCSPA'	, "Filial"} 			, {'X3_DESCENG'	, "Filial"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ""},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}	, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, ""},;
				{'X3_CONTEXT'	, ""}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}}) 
			
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AGA'}				, {'X3_ORDEM'	,'02'},;
				{'X3_CAMPO'		, 'AGA_CODIGO'}			, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Código"}				, {'X3_TITSPA'	, "Filial"},;
				{'X3_TITENG'	, "Código"}				, {'X3_DESCRIC'	, "Código de identificação do endereço"},;
				{'X3_DESCSPA'	, "Código de identificação do endereço"} 			, {'X3_DESCENG'	, "Código de identificação do endereço"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ""},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})			
				
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AGA'}				, {'X3_ORDEM'	,'03'},;
				{'X3_CAMPO'		, 'AGA_ENTIDA'}			, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 03}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Entidade"}			, {'X3_TITSPA'	, "Entidade"},;
				{'X3_TITENG'	, "Entidade"}			, {'X3_DESCRIC'	, "Entidade"},;
				{'X3_DESCSPA'	, "Entidade"} 			, {'X3_DESCENG'	, "Entidade"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ""},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, "S"},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})			
			
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AGA'}				, {'X3_ORDEM'	,'04'},;
				{'X3_CAMPO'		, 'AGA_CODENT'}			, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 25}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Código Entidade"}	, {'X3_TITSPA'	, "Código Entidade"},;
				{'X3_TITENG'	, "Código Entidade"}	, {'X3_DESCRIC'	, "Código Entidade"},;
				{'X3_DESCSPA'	, "Código Entidade"} 	, {'X3_DESCENG'	, "Código Entidade"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ""},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, "S"},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})			
				
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AGA'}				, {'X3_ORDEM'	,'05'},;
				{'X3_CAMPO'		, 'AGA_TIPO'}			, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 01}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Tipo"}				, {'X3_TITSPA'	, "Tipo"},;
				{'X3_TITENG'	, "Tipo"}				, {'X3_DESCRIC'	, "Tipo de endereço"},;
				{'X3_DESCSPA'	, "Tipo de endereço"} 	, {'X3_DESCENG'	, "Tipo de endereço"},;
				{'X3_PICTURE'	, "9"}					, {'X3_VALID'	, "Pertence('12')"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, "S"},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, "1=Comercial;2=Residencial"},;
				{'X3_CBOXSPA'	, "1=Comercial;2=Residencial"}					, {'X3_CBOXENG'	, "1=Comercial;2=Residencial"},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AGA'}				, {'X3_ORDEM'	,'06'},;
				{'X3_CAMPO'		, 'AGA_PADRAO'}			, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 01}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Padrão?"}			, {'X3_TITSPA'	, "Padrão?"},;
				{'X3_TITENG'	, "Padrão?"}			, {'X3_DESCRIC'	, "Endereço Padrão?"},;
				{'X3_DESCSPA'	, "Endereço Padrão?"} 	, {'X3_DESCENG'	, "Endereço Padrão?"},;
				{'X3_PICTURE'	, "9"}					, {'X3_VALID'	, "Pertence('12')"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, "N"},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, "1=Sim;2=Não"},;
				{'X3_CBOXSPA'	, "1=Sim;2=Não"}		, {'X3_CBOXENG'	, "1=Sim;2=Não"},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AGA'}				, {'X3_ORDEM'	,'07'},;
				{'X3_CAMPO'		, 'AGA_END'}			, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 40}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Endereço"}			, {'X3_TITSPA'	, "Endereço"},;
				{'X3_TITENG'	, "Endereço"}			, {'X3_DESCRIC'	, "Endereço da entidade"},;
				{'X3_DESCSPA'	, "Endereço da entidade"} 	, {'X3_DESCENG'	, "Endereço da entidade"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, "Vazio() .OR. Texto()"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, "N"},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
			
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AGA'}				, {'X3_ORDEM'	,'08'},;
				{'X3_CAMPO'		, 'AGA_END'}			, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 08}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "CEP"}				, {'X3_TITSPA'	, "CEP"},;
				{'X3_TITENG'	, "CEP"}				, {'X3_DESCRIC'	, "CEP da entidade"},;
				{'X3_DESCSPA'	, "CEP da entidade"} 	, {'X3_DESCENG'	, "CEP da entidade"},;
				{'X3_PICTURE'	, "@R 99999-999"}		, {'X3_VALID'	, "TK070Cep()"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, "N"},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
			
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AGA'}				, {'X3_ORDEM'	,'09'},;
				{'X3_CAMPO'		, 'AGA_BAIRRO'}			, {'X3_TIPO'	, 'C'},;
				{'X3_TAMANHO'	, 30}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Bairro"}				, {'X3_TITSPA'	, "Bairro"},;
				{'X3_TITENG'	, "Bairro"}				, {'X3_DESCRIC'	, "Bairro da entidade"},;
				{'X3_DESCSPA'	, "Bairro da entidade"}, {'X3_DESCENG'	, "Bairro da entidade"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ""},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, "N"},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})			
			
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AGA'}				, {'X3_ORDEM'	,'10'},;
				{'X3_CAMPO'		, 'AGA_MUNDES'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 40}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Município"}				, {'X3_TITSPA'	, "Município"},;
				{'X3_TITENG'	, "Município"}				, {'X3_DESCRIC'	, "Descrição do município"},;
				{'X3_DESCSPA'	, "Descrição do município"}, {'X3_DESCENG'	, "Descrição do município"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ""},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, "N"},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})							
								 			
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AGA'}				, {'X3_ORDEM'	,'11'},;
				{'X3_CAMPO'		, 'AGA_EST'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 02}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Estado"}				, {'X3_TITSPA'	, "Estado"},;
				{'X3_TITENG'	, "Estado"}				, {'X3_DESCRIC'	, "Código do estado"},;
				{'X3_DESCSPA'	, "Código do estado"}, {'X3_DESCENG'	, "Código do estado"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ""},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, "12"}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, "N"},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, "010"},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})			
			
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AGA'}				, {'X3_ORDEM'	,'12'},;
				{'X3_CAMPO'		, 'AGA_MUN'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 05}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Cód. Município"}				, {'X3_TITSPA'	, "Cód. Município"},;
				{'X3_TITENG'	, "Cód. Município"}				, {'X3_DESCRIC'	, "Código do município"},;
				{'X3_DESCSPA'	, "Código do município"}, {'X3_DESCENG'	, "Código do município"},;
				{'X3_PICTURE'	, "@9"}					, {'X3_VALID'	, "A70MunRel()"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, "CC2AGA"}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, "N"},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})			

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AGA'}				, {'X3_ORDEM'	,'13'},;
				{'X3_CAMPO'		, 'AGA_PAIS'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 03}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "País"}				, {'X3_TITSPA'	, "País"},;
				{'X3_TITENG'	, "País"}				, {'X3_DESCRIC'	, "Código do país"},;
				{'X3_DESCSPA'	, "Código do país"}		, {'X3_DESCENG'	, "Código do país"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, 'Vazio() .or. ExistCpo("SYA",M->AGA_PAIS)'},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ""},;
				{'X3_F3'		, "SYA"}				, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, "S"}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, "N"},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})			
						
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AGA'}				, {'X3_ORDEM'	,'14'},;
				{'X3_CAMPO'		, 'AGA_PAISDE'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 25}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Descrição"}			, {'X3_TITSPA'	, "Descrição"},;
				{'X3_TITENG'	, "Descrição"}			, {'X3_DESCRIC'	, "Descrição do país"},;
				{'X3_DESCSPA'	, "Descrição do país"}	, {'X3_DESCENG'	, "Descrição do país"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, 'Vazio() .or. ExistCpo("SYA",M->AGA_PAIS)'},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, 'If(!INCLUI,Posicione("SYA",1,xFilial("SYA")+AGA->AGA_PAIS,"YA_DESCR"),"")'},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "V"}					, {'X3_OBRIGAT'	, "N"},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})			
		
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AGA'}				, {'X3_ORDEM'	,'15'},;
				{'X3_CAMPO'		, 'AGA_PAISDE'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 40}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Complemento"}		, {'X3_TITSPA'	, "Complemento"},;
				{'X3_TITENG'	, "Complemento"}		, {'X3_DESCRIC'	, "Complemento"},;
				{'X3_DESCSPA'	, "Complemento"}		, {'X3_DESCENG'	, "Complemento"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, 'Vazio() .or. ExistCpo("SYA",M->AGA_PAIS)'},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, 'If(!INCLUI,Posicione("SYA",1,xFilial("SYA")+AGA->AGA_PAIS,"YA_DESCR"),"")'},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, "N"},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})																																													
						
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AGB'}				, {'X3_ORDEM'	,'01'},;
				{'X3_CAMPO'		, 'AGB_FILIAL'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, FWGETTAMFILIAL}		, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Filial"}				, {'X3_TITSPA'	, "Filial"},;
				{'X3_TITENG'	, "Filial"}				, {'X3_DESCRIC'	, "Filial"},;
				{'X3_DESCSPA'	, "Filial"}				, {'X3_DESCENG'	, "Filial"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ""},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, ""},;
				{'X3_CONTEXT'	, ""}					, {'X3_OBRIGAT'	, "N"},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})			
				
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AGB'}				, {'X3_ORDEM'	,'02'},;
				{'X3_CAMPO'		, 'AGB_CODIGO'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Código"}				, {'X3_TITSPA'	, "Código"},;
				{'X3_TITENG'	, "Código"}				, {'X3_DESCRIC'	, "Código de identificação do telefone"},;
				{'X3_DESCSPA'	, "Código de identificação do telefone"}				, {'X3_DESCENG'	, "Código de identificação do telefone"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ""},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, "S"},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})				
		
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AGB'}				, {'X3_ORDEM'	,'03'},;
				{'X3_CAMPO'		, 'AGB_ENTIDA'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 03}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Entidade"}			, {'X3_TITSPA'	, "Entidade"},;
				{'X3_TITENG'	, "Entidade"}			, {'X3_DESCRIC'	, "Entidade"},;
				{'X3_DESCSPA'	, "Entidade"}			, {'X3_DESCENG'	, "Entidade"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ""},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, "S"},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})			
						
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AGB'}				, {'X3_ORDEM'	,'04'},;
				{'X3_CAMPO'		, 'AGB_CODENT'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 25}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Entidade"}			, {'X3_TITSPA'	, "Entidade"},;
				{'X3_TITENG'	, "Entidade"}			, {'X3_DESCRIC'	, "Código da Entidade"},;
				{'X3_DESCSPA'	, "Código da Entidade"}			, {'X3_DESCENG'	, "Código da Entidade"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ""},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, "S"},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})			
						
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AGB'}				, {'X3_ORDEM'	,'05'},;
				{'X3_CAMPO'		, 'AGB_TIPO'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 01}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Tipo"}				, {'X3_TITSPA'	, "Tipo"},;
				{'X3_TITENG'	, "Tipo"}				, {'X3_DESCRIC'	, "Tipo de telefone"},;
				{'X3_DESCSPA'	, "Tipo de telefone"}	, {'X3_DESCENG'	, "Tipo de telefone"},;
				{'X3_PICTURE'	, "9"}					, {'X3_VALID'	, "Pertence('12345')"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, "S"},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, "1=Comercial;2=Residencial;3=Fax comercial;4=Fax residencial;5=Celular"},;
				{'X3_CBOXSPA'	, "1=Comercial;2=Residencial;3=Fax comercial;4=Fax residencial;5=Celular"}					, {'X3_CBOXENG'	, "1=Comercial;2=Residencial;3=Fax comercial;4=Fax residencial;5=Celular"},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})			
									
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AGB'}				, {'X3_ORDEM'	,'06'},;
				{'X3_CAMPO'		, 'AGB_PADRAO'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 01}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Padrão?"}			, {'X3_TITSPA'	, "Padrão?"},;
				{'X3_TITENG'	, "Padrão?"}			, {'X3_DESCRIC'	, "Telefone Padrão?"},;
				{'X3_DESCSPA'	, "Telefone Padrão?"}	, {'X3_DESCENG'	, "Telefone Padrão?"},;
				{'X3_PICTURE'	, "9"}					, {'X3_VALID'	, "Pertence('12')"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, "N"},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, "1=Sim;2=Não"},;
				{'X3_CBOXSPA'	, "1=Sim;2=Não"}		, {'X3_CBOXENG'	, "1=Sim;2=Não"},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})	   
								
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AGB'}				, {'X3_ORDEM'	,'07'},;
				{'X3_CAMPO'		, 'AGB_DDI'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "DDI"}				, {'X3_TITSPA'	, "DDI"},;
				{'X3_TITENG'	, "DDI"}				, {'X3_DESCRIC'	, "DDI do telefone"},;
				{'X3_DESCSPA'	, "DDI do telefone"}	, {'X3_DESCENG'	, "DDI do telefone"},;
				{'X3_PICTURE'	, "999999"}				, {'X3_VALID'	, 'IIF(!EMPTY(M->AGB_DDI), ExistCpo("ACJ",M->AGB_DDI),.T.)'},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "ACJ"}				, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, "N"},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})			
					
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AGB'}				, {'X3_ORDEM'	,'08'},;
				{'X3_CAMPO'		, 'AGB_DDD'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 03}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "DDD"}				, {'X3_TITSPA'	, "DDD"},;
				{'X3_TITENG'	, "DDD"}				, {'X3_DESCRIC'	, "DDD do telefone"},;
				{'X3_DESCSPA'	, "DDD do telefone"}	, {'X3_DESCENG'	, "DDD do telefone"},;
				{'X3_PICTURE'	, "999"}				, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}				, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, "N"},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})						
						
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AGB'}				, {'X3_ORDEM'	,'09'},;
				{'X3_CAMPO'		, 'AGB_TELEFO'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 15}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Telefone"}			, {'X3_TITSPA'	, "Telefone"},;
				{'X3_TITENG'	, "Telefone"}			, {'X3_DESCRIC'	, "Telefone da entidade"},;
				{'X3_DESCSPA'	, "Telefone da entidade"}, {'X3_DESCENG'	, "Telefone da entidade"},;
				{'X3_PICTURE'	, "@R 9999-9999"}		, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}				, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, "N"},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})			 
					
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AGB'}				, {'X3_ORDEM'	,'10'},;
				{'X3_CAMPO'		, 'AGB_COMP'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 40}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Complemento"}			, {'X3_TITSPA'	, "Complemento"},;
				{'X3_TITENG'	, "Complemento"}			, {'X3_DESCRIC'	, "Complemento"},;
				{'X3_DESCSPA'	, "Complemento"}, {'X3_DESCENG'	, "Complemento"},;
				{'X3_PICTURE'	, "@R 9999-9999"}		, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, "N"},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})			

SX3->(dbSetOrder(1))
SX3->(dbSeek("SU5"))
While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SU5" 
	cOrdem := SX3->X3_ORDEM     
	SX3->(dbSkip())
EndDo 
cOrdem	:= Val(RetAsc(SX3->X3_ORDEM,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SU5'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'U5_CODAGA'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Cód. End."}			, {'X3_TITSPA'	, "Cód. End."},;
				{'X3_TITENG'	, "Cód. End."}			, {'X3_DESCRIC'	, "Código do endereço"},;
				{'X3_DESCSPA'	, "Código do endereço"}	, {'X3_DESCENG'	, "Código do endereço"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, "N"},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
				
cOrdem	:= Val(RetAsc(SX3->X3_ORDEM,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SU5'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'U5_AGBRES'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Cód. Tel."}				, {'X3_TITSPA'	, "Cód. Tel."},;
				{'X3_TITENG'	, "Cód. Tel."}				, {'X3_DESCRIC'	, "Código tel. residencial"},;
				{'X3_DESCSPA'	, "Código tel. residencial"}				, {'X3_DESCENG'	, "Código tel. residencial"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, "N"},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})			
										
cOrdem	:= Val(RetAsc(SX3->X3_ORDEM,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)			

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SU5'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'U5_AGBCEL'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Cód. Tel."}				, {'X3_TITSPA'	, "Cód. Tel."},;
				{'X3_TITENG'	, "Cód. Tel."}				, {'X3_DESCRIC'	, "Código tel. celular"},;
				{'X3_DESCSPA'	, "Código tel. celular"}				, {'X3_DESCENG'	, "Código tel. celular"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, "N"},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})				
									
cOrdem	:= Val(RetAsc(SX3->X3_ORDEM,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)			
	
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SU5'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'U5_AGBFAX'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Cód. Tel."}				, {'X3_TITSPA'	, "Cód. Tel."},;
				{'X3_TITENG'	, "Cód. Tel."}				, {'X3_DESCRIC'	, "Código tel. fax"},;
				{'X3_DESCSPA'	, "Código tel. fax"}				, {'X3_DESCENG'	, "Código tel. fax"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, "N"},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})	
										
cOrdem	:= Val(RetAsc(SX3->X3_ORDEM,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)			
	
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SU5'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'U5_AGBCOM'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Cód. Tel."}				, {'X3_TITSPA'	, "Cód. Tel."},;
				{'X3_TITENG'	, "Cód. Tel."}				, {'X3_DESCRIC'	, "Código tel. comercial"},;
				{'X3_DESCSPA'	, "Código tel. comercial"}				, {'X3_DESCENG'	, "Código tel. comercial"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, "N"},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AGC'}				, {'X3_ORDEM'	,'01'},;
				{'X3_CAMPO'		, 'AGC_FILIAL'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 02}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Filial"}				, {'X3_TITSPA'	, "Filial"},;
				{'X3_TITENG'	, "Filial"}				, {'X3_DESCRIC'	, "Filial do Sistema"},;
				{'X3_DESCSPA'	, "Filial do Sistema"}				, {'X3_DESCENG'	, "Filial do Sistema"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, ""},;
				{'X3_CONTEXT'	, ""}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AGC'}				, {'X3_ORDEM'	,'02'},;
				{'X3_CAMPO'		, 'AGC_COD'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 08}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Codigo"}				, {'X3_TITSPA'	, "Codigo"},;
				{'X3_TITENG'	, "Codigo"}				, {'X3_DESCRIC'	, "Codigo da Regra"},;
				{'X3_DESCSPA'	, "Codigo da Regra"}				, {'X3_DESCENG'	, "Codigo da Regra"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, "TKNUMERO('AGC','AGC_COD')"},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, "S"}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, "N"},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AGC'}				, {'X3_ORDEM'	,'03'},;
				{'X3_CAMPO'		, 'AGC_DESCRI'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 200}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Descricao"}				, {'X3_TITSPA'	, "Descricao"},;
				{'X3_TITENG'	, "Descricao"}				, {'X3_DESCRIC'	, "Descrição da Regra"},;
				{'X3_DESCSPA'	, "Descrição da Regra"}				, {'X3_DESCENG'	, "Descrição da Regra"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, "S"}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
				
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AGC'}				, {'X3_ORDEM'	,'04'},;
				{'X3_CAMPO'		, 'AGC_CODENT'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 25}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Cliente"}				, {'X3_TITSPA'	, "Cliente"},;
				{'X3_TITENG'	, "Cliente"}				, {'X3_DESCRIC'	, "Cliente"},;
				{'X3_DESCSPA'	, "Cliente"}				, {'X3_DESCENG'	, "Cliente"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "TMK013"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, "S"}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AGC'}				, {'X3_ORDEM'	,'05'},;
				{'X3_CAMPO'		, 'AGC_CODSB1'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 15}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Produto"}				, {'X3_TITSPA'	, "Produto"},;
				{'X3_TITENG'	, "Produto"}				, {'X3_DESCRIC'	, "Produto"},;
				{'X3_DESCSPA'	, "Produto"}				, {'X3_DESCENG'	, "Produto"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, "Empty(M->AGC_CODSB1) .OR. ExistCpo('SB1')"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "SB1"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, "S"}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})  	
	
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AGC'}				, {'X3_ORDEM'	,'06'},;
				{'X3_CAMPO'		, 'AGC_SEVCOD'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 01}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Criticidade"}				, {'X3_TITSPA'	, "Criticidade"},;
				{'X3_TITENG'	, "Criticidade"}				, {'X3_DESCRIC'	, "Criticidade do Problema"},;
				{'X3_DESCSPA'	, "Criticidade do Problema"}				, {'X3_DESCENG'	, "Criticidade do Problema"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, "Empty(M->AGC_SEVCOD) .OR. Pertence('12345')"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, "5=Crítica;4=Alta;3=Média;2=Baixa;1=Requisição de alteração de especificação"},;
				{'X3_CBOXSPA'	, "5=Crítica;4=Alta;3=Média;2=Baixa;1=Requisição de alteração de especificação"}					, {'X3_CBOXENG'	, "5=Crítica;4=Alta;3=Média;2=Baixa;1=Requisição de alteração de especificação"},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AGC'}				, {'X3_ORDEM'	,'07'},;
				{'X3_CAMPO'		, 'AGC_STATUS'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 01}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Status"}				, {'X3_TITSPA'	, "Status"},;
				{'X3_TITENG'	, "Status"}				, {'X3_DESCRIC'	, "Status"},;
				{'X3_DESCSPA'	, "Status"}				, {'X3_DESCENG'	, "Status"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, "Pertence('12')  "},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, '"1"'},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, "1=Ativo;2=Inativo"},;
				{'X3_CBOXSPA'	, "1=Ativo;2=Inativo"}					, {'X3_CBOXENG'	, "1=Ativo;2=Inativo"},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AGC'}				, {'X3_ORDEM'	,'08'},;
				{'X3_CAMPO'		, 'AGC_CODORI'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 08}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Cod. Origem"}				, {'X3_TITSPA'	, "Cod. Origem"},;
				{'X3_TITENG'	, "Cod. Origem"}				, {'X3_DESCRIC'	, "Codigo do tipo de Origem"},;
				{'X3_DESCSPA'	, "Codigo do tipo de Origem"}				, {'X3_DESCENG'	, "Codigo do tipo de Origem"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, "EMPTY(M->AGC_CODORI) .OR. FQNCNTAB('3',M->AGC_CODORI,.T.)"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "QIC"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, "S"}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AGC'}				, {'X3_ORDEM'	,'09'},;
				{'X3_CAMPO'		, 'AGC_CODEFE'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 08}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Cod. Efeitos"}				, {'X3_TITSPA'	, "Cod. Efeitos"},;
				{'X3_TITENG'	, "Cod. Efeitos"}				, {'X3_DESCRIC'	, "Codigo dos Efeitos"},;
				{'X3_DESCSPA'	, "Codigo dos Efeitos"}				, {'X3_DESCENG'	, "Codigo dos Efeitos"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, "EMPTY(M->AGC_CODEFE) .OR. FQNCNTAB('2',M->AGC_CODEFE,.T.)"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "QIB"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, "S"}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
	
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AGC'}				, {'X3_ORDEM'	,'10'},;
				{'X3_CAMPO'		, 'AGC_CODCAT'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 08}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Cod. Categ."}				, {'X3_TITSPA'	, "Cod. Categ."},;
				{'X3_TITENG'	, "Cod. Categ."}				, {'X3_DESCRIC'	, "Codigo da Categoria"},;
				{'X3_DESCSPA'	, "Codigo da Categoria"}				, {'X3_DESCENG'	, "Codigo da Categoria"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, "EMPTY(M->AGC_CODCAT) .OR. FQNCNTAB('4',M->AGC_CODCAT,.T.)"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "QID"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, "S"}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
                                     
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AGC'}				, {'X3_ORDEM'	,'11'},;
				{'X3_CAMPO'		, 'AGC_CODCAU'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 08}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Cod. Causa"}				, {'X3_TITSPA'	, "Cod. Causa"},;
				{'X3_TITENG'	, "Cod. Causa"}				, {'X3_DESCRIC'	, "Codigo da Causa"},;
				{'X3_DESCSPA'	, "Codigo da Causa"}				, {'X3_DESCENG'	, "Codigo da Causa"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, "EMPTY(M->AGC_CODCAU) .OR. FQNCNTAB('1',M->AGC_CODCAU,.T.)"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "QIA"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, "S"}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AGC'}				, {'X3_ORDEM'	,'12'},;
				{'X3_CAMPO'		, 'AGC_EVENTO'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 01}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Evento"}				, {'X3_TITSPA'	, "Evento"},;
				{'X3_TITENG'	, "Evento"}				, {'X3_DESCRIC'	, "Evento"},;
				{'X3_DESCSPA'	, "Evento"}				, {'X3_DESCENG'	, "Evento"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, "Pertence('12345678')  "},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, "1=Abertura;2=Atualização;3=Encerramento;4=Geração de FNC;5=Transferencia Equipe;6=Inicio SLA;7=Pausa SLA;8=Fim SLA"},;
				{'X3_CBOXSPA'	, "1=Abertura;2=Atualização;3=Encerramento;4=Geração de FNC;5=Transferencia Equipe;6=Inicio SLA;7=Pausa SLA;8=Fim SLA"}					, {'X3_CBOXENG'	, "1=Abertura;2=Atualização;3=Encerramento;4=Geração de FNC;5=Transferencia Equipe;6=Inicio SLA;7=Pausa SLA;8=Fim SLA"},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AGC'}				, {'X3_ORDEM'	,'13'},;
				{'X3_CAMPO'		, 'AGC_GRUPO'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 02}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Equipe"}				, {'X3_TITSPA'	, "Equipe"},;
				{'X3_TITENG'	, "Equipe"}				, {'X3_DESCRIC'	, "Equipe"},;
				{'X3_DESCSPA'	, "Equipe"}				, {'X3_DESCENG'	, "Equipe"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, "Empty(M->AGC_GRUPO) .OR. ExistCpo('SU0')"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "SU0"}				, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, "S"}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, "M->AGC_EVENTO=='5'"},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AGC'}				, {'X3_ORDEM'	,'14'},;
				{'X3_CAMPO'		, 'AGC_INIVIG'}			, {'X3_TIPO'	,'D'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Ini Vigencia"}				, {'X3_TITSPA'	, "Ini Vigencia"},;
				{'X3_TITENG'	, "Ini Vigencia"}				, {'X3_DESCRIC'	, "Inicio da Vigencia"},;
				{'X3_DESCSPA'	, "Inicio da Vigencia"}				, {'X3_DESCENG'	, "Inicio da Vigencia"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, "IIF( !Empty(M->AGC_FIMVIG), (M->AGC_FIMVIG > M->AGC_INIVIG), .T.)"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AGC'}				, {'X3_ORDEM'	,'15'},;
				{'X3_CAMPO'		, 'AGC_FIMVIG'}			, {'X3_TIPO'	,'D'},;
				{'X3_TAMANHO'	, 08}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Fim Vigencia"}				, {'X3_TITSPA'	, "Fim Vigencia"},;
				{'X3_TITENG'	, "Fim Vigencia"}				, {'X3_DESCRIC'	, "Fim da Vigencia"},;
				{'X3_DESCSPA'	, "Fim da Vigencia"}				, {'X3_DESCENG'	, "Fim da Vigencia"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, "M->AGC_FIMVIG > M->AGC_INIVIG"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AGC'}				, {'X3_ORDEM'	,'16'},;
				{'X3_CAMPO'		, 'AGC_WFTEMP'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Modelo WF"}				, {'X3_TITSPA'	, "Modelo WF"},;
				{'X3_TITENG'	, "Modelo WF"}				, {'X3_DESCRIC'	, "Modelo de Workflow enviado pelo ação"},;
				{'X3_DESCSPA'	, "Modelo de Workflow enviado pelo ação"}				, {'X3_DESCENG'	, "Modelo de Workflow enviado pelo ação"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, "ExistCpo('SKY')"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "SKY"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AGD'}				, {'X3_ORDEM'	,'01'},;
				{'X3_CAMPO'		, 'AGD_FILIAL'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 02}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Filial"}				, {'X3_TITSPA'	, "Filial"},;
				{'X3_TITENG'	, "Filial"}				, {'X3_DESCRIC'	, "Filial do Sistema"},;
				{'X3_DESCSPA'	, "Filial do Sistema"}				, {'X3_DESCENG'	, "Filial do Sistema"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, ""},;
				{'X3_CONTEXT'	, ""}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AGD'}				, {'X3_ORDEM'	,'02'},;
				{'X3_CAMPO'		, 'AGD_COD'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 08}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Codigo"}				, {'X3_TITSPA'	, "Codigo"},;
				{'X3_TITENG'	, "Codigo"}				, {'X3_DESCRIC'	, "Codigo da Regra"},;
				{'X3_DESCSPA'	, "Codigo da Regra"}				, {'X3_DESCENG'	, "Codigo da Regra"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, "S"}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
	
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AGD'}				, {'X3_ORDEM'	,'03'},;
				{'X3_CAMPO'		, 'AGD_ITEM'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 03}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Item"}				, {'X3_TITSPA'	, "Item"},;
				{'X3_TITENG'	, "Item"}				, {'X3_DESCRIC'	, "Item"},;
				{'X3_DESCSPA'	, "Item"}				, {'X3_DESCENG'	, "Item"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, "S"}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
	
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AGD'}				, {'X3_ORDEM'	,'03'},;
				{'X3_CAMPO'		, 'AGD_TIPO'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 01}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Tipo"}				, {'X3_TITSPA'	, "Tipo"},;
				{'X3_TITENG'	, "Tipo"}				, {'X3_DESCRIC'	, "Tipo"},;
				{'X3_DESCSPA'	, "Tipo"}				, {'X3_DESCENG'	, "Tipo"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, "s"}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AGD'}				, {'X3_ORDEM'	,'04'},;
				{'X3_CAMPO'		, 'AGD_CODBLK'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 50}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Executar"}				, {'X3_TITSPA'	, "Executar"},;
				{'X3_TITENG'	, "Executar"}				, {'X3_DESCRIC'	, "Funcao executada na resposta do WF"},;
				{'X3_DESCSPA'	, "Funcao executada na resposta do WF"}				, {'X3_DESCENG'	, "Funcao executada na resposta do WF"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, 'A370VERFOR()'},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
	
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AGD'}				, {'X3_ORDEM'	,'05'},;
				{'X3_CAMPO'		, 'AGD_CODSU9'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Ocorrencia"}				, {'X3_TITSPA'	, "Ocorrencia"},;
				{'X3_TITENG'	, "Ocorrencia"}				, {'X3_DESCRIC'	, "Ocorrencia"},;
				{'X3_DESCSPA'	, "Ocorrencia"}				, {'X3_DESCENG'	, "Ocorrencia"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, "Empty(M->AGD_CODSU9) .OR. ExistCpo('SU9',, 2)"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "SU9"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, "S"}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}}) 	   

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AGD'}				, {'X3_ORDEM'	,'06'},;
				{'X3_CAMPO'		, 'AGD_NMSU9'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 20}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Descricao"}				, {'X3_TITSPA'	, "Descricao"},;
				{'X3_TITENG'	, "Descricao"}				, {'X3_DESCRIC'	, "Descricao"},;
				{'X3_DESCSPA'	, "Descricao"}				, {'X3_DESCENG'	, "Descricao"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, 'IF(!INCLUI,POSICIONE("SU9", 2, xFilial("SU9")+AGD->AGD_CODSU9,"U9_DESC"),"")'},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "V"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AGD'}				, {'X3_ORDEM'	,'07'},;
				{'X3_CAMPO'		, 'AGD_CODSUQ'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Acao"}				, {'X3_TITSPA'	, "Acao"},;
				{'X3_TITENG'	, "Acao"}				, {'X3_DESCRIC'	, "Acao"},;
				{'X3_DESCSPA'	, "Acao"}				, {'X3_DESCENG'	, "Acao"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, "Empty(M->AGD_CODSUQ) .OR. ExistCpo('SUQ')"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "SUQ"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, "S"}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AGD'}				, {'X3_ORDEM'	,'08'},;
				{'X3_CAMPO'		, 'AGD_NMSUQ'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 20}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Descricao"}				, {'X3_TITSPA'	, "Descricao"},;
				{'X3_TITENG'	, "Descricao"}				, {'X3_DESCRIC'	, "Descricao"},;
				{'X3_DESCSPA'	, "Descricao"}				, {'X3_DESCENG'	, "Descricao"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, 'IF(!INCLUI,POSICIONE("SUQ", 1, xFilial("SUQ")+AGD->AGD_CODSUQ,"UQ_DESC"),"")'},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "V"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
	
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AGD'}				, {'X3_ORDEM'	,'09'},;
				{'X3_CAMPO'		, 'AGD_CODRES'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 01}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Resposta"}				, {'X3_TITSPA'	, "Resposta"},;
				{'X3_TITENG'	, "Resposta"}				, {'X3_DESCRIC'	, "Resposta"},;
				{'X3_DESCSPA'	, "Resposta"}				, {'X3_DESCENG'	, "Resposta"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, "S"}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})			


SX3->(dbSetOrder(1))
SX3->(dbSeek("SUQ"))
While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SUQ" 
	cOrdem := SX3->X3_ORDEM     
	SX3->(dbSkip())
EndDo 


SX3->(dbSetOrder(2))
If !DbSeek("UQ_INTTEC")
	cOrdem	:= Val(RetAsc(SX3->X3_ORDEM,2,.F.)) + 1
	cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
	AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SUQ'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'UQ_INTTEC'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 01}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Gera CT ?"}				, {'X3_TITSPA'	, "Gera CT ?"},;
				{'X3_TITENG'	, "Gera CT ?"}				, {'X3_DESCRIC'	, "Gera chamado tecnico ?"},;
				{'X3_DESCSPA'	, "Gera chamado tecnico ?"}				, {'X3_DESCENG'	, "Gera chamado tecnico ?"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, "Vazio() .Or. Pertence('12')"},;
				{'X3_USADO'		, '€€€€€€€€€€€€€€ '}	, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, "S"}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, ""},;
				{'X3_CONTEXT'	, ""}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})                     
				
	aPHelpPor := {	"Se a ação irá gerar um      "	,;
					"Chamado Técnico.            "	}
	PutHelp("PUQ_INTTEC",aPHelpPor,aPHelpPor,aPHelpPor,.T.)								
EndIf

DbSetOrder(2)				
If !DbSeek("UQ_TECOCOR")				
	cOrdem	:= Val(RetAsc(SX3->X3_ORDEM,2,.F.)) + 1
	cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
	AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SUQ'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'UQ_TECOCOR'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Oco/Prb Tec"}				, {'X3_TITSPA'	, "Oco/Prb Tec"},;
				{'X3_TITENG'	, "Oco/Prb Tec"}				, {'X3_DESCRIC'	, "Ocorrencia/Problema Tec"},;
				{'X3_DESCSPA'	, "Ocorrencia/Problema Tec"}				, {'X3_DESCENG'	, "Ocorrencia/Problema Tec"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, "Vazio() .Or. ExistCPO('AAG', M->UQ_TECOCOR)"},;
				{'X3_USADO'		, '€€€€€€€€€€€€€€ '}	, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "AAG"}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, "S"}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, ""},;
				{'X3_CONTEXT'	, ""}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})                     
				
	aPHelpPor := {	"Ocorrencia do field service "	,;
					"que irá para o Chamado      "	,;
					"Tecnico."						}
	PutHelp("PUQ_TECOCOR",aPHelpPor,aPHelpPor,aPHelpPor,.T.)								
EndIf

DbSetOrder(2)
If !DbSeek("UQ_TECCLAS")
	cOrdem	:= Val(RetAsc(SX3->X3_ORDEM,2,.F.)) + 1
	cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
	AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SUQ'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'UQ_TECCLAS'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 03}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Class. Tec"}			, {'X3_TITSPA'	, "Class. Tec"},;
				{'X3_TITENG'	, "Class. Tec"}			, {'X3_DESCRIC'	, "Classificacao Tec"},;
				{'X3_DESCSPA'	, "Classificacao Tec"}	, {'X3_DESCENG'	, "Classificacao Tec"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, "Vazio() .Or. ExistCPO('SX5', 'A3' + M->UQ_TECCLAS)"},;
				{'X3_USADO'		, '€€€€€€€€€€€€€€ '}	, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "A3"}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, "S"}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, ""},;
				{'X3_CONTEXT'	, ""}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})                    
				
	aPHelpPor := {	"Classificação do field      "	,;
					"service que irá para o      "	,;
					"Chamado Tecnico."				}
	PutHelp("PUQ_TECCLAS",aPHelpPor,aPHelpPor,aPHelpPor,.T.)								
EndIf

SX3->(dbSetOrder(1))
SX3->(dbSeek("SUD"))
While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SUD" 
	cOrdem := SX3->X3_ORDEM     
	SX3->(dbSkip())
EndDo 

DbSetOrder(2)
If !DbSeek("UD_NSERIE")
	cOrdem	:= Val(RetAsc(SX3->X3_ORDEM,2,.F.)) + 1
	cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
	AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SUD'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'UD_NSERIE'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 20}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Num. Serie"}			, {'X3_TITSPA'	, "Num. Serie"},;
				{'X3_TITENG'	, "Num. Serie"}			, {'X3_DESCRIC'	, "Numero de serie"},;
				{'X3_DESCSPA'	, "Numero de serie"}	, {'X3_DESCENG'	, "Numero de serie"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, 'TK272NSVal()'},;
				{'X3_USADO'		, "€€€€€€€€€€€€€€ "}	, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, "S"}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, ""},;
				{'X3_CONTEXT'	, ""}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

	aPHelpPor := {	"Número de série utilizado   "	,;
					"para a geração do número de "	,;
					"Chamado Técnico."				}
	PutHelp("PUD_NSERIE",aPHelpPor,aPHelpPor,aPHelpPor,.T.)								
EndIf

SX3->(dbSetOrder(1))
SX3->(dbSeek("AB9"))
While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "AB9" 
	cOrdem := SX3->X3_ORDEM     
	SX3->(dbSkip())
EndDo 

SX3->(dbSetOrder(2))
If !DbSeek("AB9_TMKLST")
	cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
	AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AB9'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'AB9_TMKLST'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Lista TMK"}				, {'X3_TITSPA'	, "Lista TMK"},;
				{'X3_TITENG'	, "Lista TMK"}				, {'X3_DESCRIC'	, "Lista de contato do TMK"},;
				{'X3_DESCSPA'	, "Lista de contato do TMK"}				, {'X3_DESCENG'	, "Lista de contato do TMK"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, '€€€€€€€€€€€€€€ '}	, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, "S"}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, ""},;
				{'X3_CONTEXT'	, ""}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
                      			                            
	aPHelpPor := {	"Código da lista de contatos gerada   "	,;
					"a partir dos atendimentos das Ordens "	,;
					"de Serviço, com o objetivo de avaliar" ,;
					"a satisfação pós atendimento da Ordem" ,;
					"de Serviço."							}
	PutHelp("PAB9_TMKLST",aPHelpPor,aPHelpPor,aPHelpPor,.T.)								
EndIf

SX3->(dbSetOrder(1))
SX3->(dbSeek("AB7"))
While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "AB7" 
	cOrdem := SX3->X3_ORDEM     
	SX3->(dbSkip())
EndDo 

SX3->(dbSetOrder(2))
If !SX3->( DbSeek( "AB7_CODCONT" ) )
	cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
	AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AB7'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'AB7_CODCONT'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Contato"}				, {'X3_TITSPA'	, "Contato"},;
				{'X3_TITENG'	, "Contato"}				, {'X3_DESCRIC'	, "Codigo do contato"},;
				{'X3_DESCSPA'	, "Codigo do contato"}				, {'X3_DESCENG'	, "Codigo do contato"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, 'Vazio() .Or. TkVldContato("SA1", M->AB6_CODCLI+M->AB6_LOJA)'},;
				{'X3_USADO'		, '€€€€€€€€€€€€€€ '}	, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "CNTOS"}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "S"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, "N"},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
	
	aPHelpPor := {"Código do contato da entrega/montagem."}
	PutHelp("PAB7_CODCONT",aPHelpPor,aPHelpPor,aPHelpPor,.T.)								
EndIf

SX3->(dbSetOrder(2))
If SX3->(dbSeek("K5_PAUSEDT")) .And. SX3->X3_TAMANHO == 6
	AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SK5'}				, {'X3_ORDEM'	,'10'},;
					{'X3_CAMPO'		, 'K5_PAUSEDT'}			,{'X3_TAMANHO'	, 15};
					})
EndIf 

SX3->(dbSetOrder(1))
SX3->(dbSeek("ADE"))
While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "ADE" 
	cOrdem := SX3->X3_ORDEM     
	SX3->(dbSkip())
EndDo 

DbSetOrder(2)
If !DbSeek("ADE_DINISL")
	cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
	AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'ADE_DINISL'}			, {'X3_TIPO'	,'D'},;
				{'X3_TAMANHO'	, 08}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Dt.Ini SLA"}			, {'X3_TITSPA'	, "Dt.Ini SLA"},;
				{'X3_TITENG'	, "Dt.Ini SLA"}			, {'X3_DESCRIC'	, "Data de Inicio do SLA"},;
				{'X3_DESCSPA'	, "Data de Inicio do SLA"}	, {'X3_DESCENG'	, "Data de Inicio do SLA"},;
				{'X3_PICTURE'	, "99/99/99"}			, {'X3_VALID'	, ''},;
				{'X3_USADO'		, '€€€€€€€€€€€€€€ '}	, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "V"}					, {'X3_VISUAL'	, ""},;
				{'X3_CONTEXT'	, ""}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})                   
				
	aPHelpPor := {	"Data em que foi iniciado o "	,;
					" SLA do chamado."	}
	PutHelp("ADE_DINISL",aPHelpPor,aPHelpPor,aPHelpPor,.T.)								
EndIf

DbSetOrder(2)				
If !DbSeek("ADE_HINISL")				
	cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
	AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'ADE_HINISL'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 05}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Hr.Ini SLA"}			, {'X3_TITSPA'	, "Hr.Ini SLA"},;
				{'X3_TITENG'	, "Hr.Ini SLA"}			, {'X3_DESCRIC'	, "Hora de Inicio do SLA"},;
				{'X3_DESCSPA'	, "Hora de Inicio do SLA"}	, {'X3_DESCENG'	, "Hora de Inicio do SLA"},;
				{'X3_PICTURE'	, "99:99"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, '€€€€€€€€€€€€€€ '}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, ""}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})                    
				
	aPHelpPor := {	"Hora em que foi iniciado  "	,;
					" o SLA do chamado.      "}
	PutHelp("ADE_HINISL",aPHelpPor,aPHelpPor,aPHelpPor,.T.)								
EndIf


DbSetOrder(2)
If !DbSeek("ADE_DPSEUL") 
	cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
	AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'ADE_DPSEUL'}			, {'X3_TIPO'	,'D'},;
				{'X3_TAMANHO'	, 08}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Dt. Pausa SLA"}		, {'X3_TITSPA'	, "Dt. Pausa SLA"},;
				{'X3_TITENG'	, "Dt. Pausa SLA"}		, {'X3_DESCRIC'	, "Data da ultima pausa do SLA"},;
				{'X3_DESCSPA'	, "Data da ultima pausa do SLA"}, {'X3_DESCENG'	, "Data da ultima pausa do SLA"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, '€€€€€€€€€€€€€€ '}	, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, ""}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})                   
				
	aPHelpPor := {	"Data que foi a ultima  "	,;
					"Pausa no SLA."}
	PutHelp("ADE_DPSEUL",aPHelpPor,aPHelpPor,aPHelpPor,.T.)								
EndIf

DbSetOrder(2)
If !DbSeek("ADE_HPSEUL")
	cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
	AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'ADE_HPSEUL'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 05}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Hr. Pausa SLA"}				, {'X3_TITSPA'	, "Hr. Pausa SLA"},;
				{'X3_TITENG'	, "Hr. Pausa SLA"}				, {'X3_DESCRIC'	, "Hr da ultima pausa do SLA"},;
				{'X3_DESCSPA'	, "Hr da ultima pausa do SLA"}				, {'X3_DESCENG'	, "Hr da ultima pausa do SLA"},;
				{'X3_PICTURE'	, "99:99"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, '€€€€€€€€€€€€€€ '}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, ""}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, ""}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

	aPHelpPor := {	"Hora que foi a ultima  "	,;
					"Pausa no SLA."}
	PutHelp("ADE_HPSEUL",aPHelpPor,aPHelpPor,aPHelpPor,.T.)								
EndIf

DbSetOrder(2)
If !DbSeek("ADE_DPSE1S")
	cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
	AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'ADE_DPSE1S'}			, {'X3_TIPO'	,'D'},;
				{'X3_TAMANHO'	, 08}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Dt.Pse SLA"}				, {'X3_TITSPA'	, "Dt.Pse SLA"},;
				{'X3_TITENG'	, "Dt.Pse SLA"}				, {'X3_DESCRIC'	, "Data da primeira pausa no SLA"},;
				{'X3_DESCSPA'	, "Data da primeira pausa no SLA"}				, {'X3_DESCENG'	, "Data da primeira pausa no SLA"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, '€€€€€€€€€€€€€€ '}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, ""}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})                  
				
	aPHelpPor := {	"Data em que foi pausado o  "	,;
					"SLA do chamado pela primeiravez."}
	PutHelp("ADE_DPSE1S",aPHelpPor,aPHelpPor,aPHelpPor,.T.)								
EndIf

DbSetOrder(2)
If !DbSeek("ADE_HPSE1S")
	cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
	AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'ADE_HPSE1S'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 05}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Hr.Ini SLA"}				, {'X3_TITSPA'	, "Hr.Ini SLA"},;
				{'X3_TITENG'	, "Hr.Ini SLA"}				, {'X3_DESCRIC'	, "Hora de Inicio do SLA"},;
				{'X3_DESCSPA'	, "Hora de Inicio do SLA"}				, {'X3_DESCENG'	, "Hora de Inicio do SLA"},;
				{'X3_PICTURE'	, "99:99"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, '€€€€€€€€€€€€€€ '}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, ""}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, ""}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})                 
				
	aPHelpPor := {	"Hora em que foi pausado o ",;
					"SLA do chamado pela "	,;
					"primeira vez. "				}
	PutHelp("ADE_HPSE1S",aPHelpPor,aPHelpPor,aPHelpPor,.T.)								
EndIf

DbSetOrder(2)
If !DbSeek("ADE_DATUSL")
	cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
	AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'ADE_DATUSL'}			, {'X3_TIPO'	,'D'},;
				{'X3_TAMANHO'	, 08}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Dt.Atu SLA"}			, {'X3_TITSPA'	, "Dt.Atu SLA"},;
				{'X3_TITENG'	, "Dt.Atu SLA"}			, {'X3_DESCRIC'	, "Data de Atualização do SLA"},;
				{'X3_DESCSPA'	, "Data de Atualização do SLA"}				, {'X3_DESCENG'	, "Data de Atualização do SLA"},;
				{'X3_PICTURE'	, "99/99/99"}				, {'X3_VALID'	, ''},;
				{'X3_USADO'		, '€€€€€€€€€€€€€€ '}	, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, ""}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, ""}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})                      
				
	aPHelpPor := {	"Data em que foi atualizado ",;
					"o SLA do chamado."	}
	PutHelp("ADE_DATUSL",aPHelpPor,aPHelpPor,aPHelpPor,.T.)								
EndIf


DbSetOrder(2)
If !DbSeek("ADE_HATUSL")
	cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
	AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'ADE_HATUSL'}			, {'X3_TIPO'	,'D'},;
				{'X3_TAMANHO'	, 08}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Hr.Atu SLA"}				, {'X3_TITSPA'	, "Hr.Atu SLA"},;
				{'X3_TITENG'	, "Hr.Atu SLA"}				, {'X3_DESCRIC'	, "Hora de Atualização do SLA"},;
				{'X3_DESCSPA'	, "Hora de Atualização do SLA"}				, {'X3_DESCENG'	, "Hora de Atualização do SLA"},;
				{'X3_PICTURE'	, "99:99"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, '€€€€€€€€€€€€€€ '}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, ""}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, ""}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})         
				
	aPHelpPor := {	"Hora em que foi atualizado ",;
					"o SLA do chamado."	}
	PutHelp("ADE_HATUSL",aPHelpPor,aPHelpPor,aPHelpPor,.T.)								
EndIf


DbSetOrder(2)
If !DbSeek("ADE_DENCSL")
	cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
	AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'ADE_DENCSL'}			, {'X3_TIPO'	,'D'},;
				{'X3_TAMANHO'	, 08}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Dt.Enc SLA"}				, {'X3_TITSPA'	, "Dt.Enc SLA"},;
				{'X3_TITENG'	, "Dt.Enc SLA"}				, {'X3_DESCRIC'	, "Data de Encerramento do SLA"},;
				{'X3_DESCSPA'	, "Data de Encerramento do SLA"}				, {'X3_DESCENG'	, "Data de Encerramento do SLA"},;
				{'X3_PICTURE'	, "99/99/99"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, '€€€€€€€€€€€€€€ '}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, ""}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, ""}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
				
	aPHelpPor := {	"Data em que foi encerrado o ",;
					"SLA do chamado."	}
	PutHelp("ADE_DENCSL",aPHelpPor,aPHelpPor,aPHelpPor,.T.)								
EndIf


DbSetOrder(2)
If !DbSeek("ADE_HENCSL")
	cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
	AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'ADE_HENCSL'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 05}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Hr.Enc SLA"}				, {'X3_TITSPA'	, "Hr.Enc SLA"},;
				{'X3_TITENG'	, "Hr.Enc SLA"}				, {'X3_DESCRIC'	, "Hora de Encerramento do SLA"},;
				{'X3_DESCSPA'	, "Hora de Encerramento do SLA"}				, {'X3_DESCENG'	, "Hora de Encerramento do SLA"},;
				{'X3_PICTURE'	, "99:99"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, '€€€€€€€€€€€€€€ '}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, ""}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, ""}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
				
	aPHelpPor := {	"Hora em que foi encerrado o ",;
					"SLA do chamado."	}
	PutHelp("ADE_HENCSL",aPHelpPor,aPHelpPor,aPHelpPor,.T.)								
EndIf


DbSetOrder(2)
If !DbSeek("ADE_DENCCH")
cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'ADE_DENCCH'}			, {'X3_TIPO'	,'D'},;
				{'X3_TAMANHO'	, 08}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Dt.Enc Ch"}				, {'X3_TITSPA'	, "Dt.Enc Ch"},;
				{'X3_TITENG'	, "Dt.Enc Ch"}				, {'X3_DESCRIC'	, "Data de Encerramento do Chamado"},;
				{'X3_DESCSPA'	, "Data de Encerramento do Chamado"}				, {'X3_DESCENG'	, "Data de Encerramento do Chamado"},;
				{'X3_PICTURE'	, "99/99/99"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, '€€€€€€€€€€€€€€ '}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, ""}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, ""}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})                    
				
	aPHelpPor := {	"Data de Encerramento do ", ;
	 						"Chamado"}
	PutHelp("ADE_DENCCH",aPHelpPor,aPHelpPor,aPHelpPor,.T.)	
									
EndIf

DbSetOrder(2)
If !DbSeek("ADE_HENCCH")
cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'ADE_HENCCH'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 05}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Hr.Enc SLA"}				, {'X3_TITSPA'	, "Hr.Enc SLA"},;
				{'X3_TITENG'	, "Hr.Enc SLA"}				, {'X3_DESCRIC'	, "Hora de Encerramento do Chamado"},;
				{'X3_DESCSPA'	, "Hora de Encerramento do Chamado"}				, {'X3_DESCENG'	, "Hora de Encerramento do Chamado"},;
				{'X3_PICTURE'	, "99:99"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, '€€€€€€€€€€€€€€ '}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, ""}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, ""}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})                
				
	aPHelpPor := {	"Hora em que foi encerrado ", ;
	 						"o SLA do chamado."}
	PutHelp("ADE_HENCCH",aPHelpPor,aPHelpPor,aPHelpPor,.T.)	
									
EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADK_FILIAL"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADK'}				, {'X3_ORDEM'	,'01'},;
				{'X3_CAMPO'		, 'ADK_FILIAL'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, FWGETTAMFILIAL}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Filial"}				, {'X3_TITSPA'	, "Filial"},;
				{'X3_TITENG'	, "Filial"}				, {'X3_DESCRIC'	, "Filial do Sistema"},;
				{'X3_DESCSPA'	, "Filial do Sistema"}				, {'X3_DESCENG'	, "Filial do Sistema"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "€€"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, "€"},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
				
	//Help do Campo ADK_FILIAL
	aPHelpPor := {"Filial do Sistema"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADK_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADK_COD"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADK'}				, {'X3_ORDEM'	,'02'},;
				{'X3_CAMPO'		, 'ADK_COD'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Codigo"}				, {'X3_TITSPA'	, "Codigo"},;
				{'X3_TITENG'	, "Codigo"}				, {'X3_DESCRIC'	, "Codigo da unidade"},;
				{'X3_DESCSPA'	, "Codigo da unidade"}				, {'X3_DESCENG'	, "Codigo da unidade"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, "ExistChav('ADK')"},;
				{'X3_USADO'		, X3_USADO_NAOALTERA}		, {'X3_RELACAO'	, "GetSxeNum('ADK','ADK_COD')"},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, "‡€"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, "€"},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
	
	//Help do Campo
	aPHelpPor := {"Codigo da unidade"}	//"Codigo da unidade"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADK_COD",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADK_NOME"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADK'}				, {'X3_ORDEM'	,'03'},;
				{'X3_CAMPO'		, 'ADK_NOME'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 40}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Nome"}				, {'X3_TITSPA'	, "Nome"},;
				{'X3_TITENG'	, "Nome"}				, {'X3_DESCRIC'	, "Nome da unidade"},;
				{'X3_DESCSPA'	, "Nome da unidade"}				, {'X3_DESCENG'	, "Nome da unidade"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "—€"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, "€"},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
	//Help do Campo
	aPHelpPor := {"Nome da unidade"}	//"Nome da unidade"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADK_NOME",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADK_CNPJ"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADK'}				, {'X3_ORDEM'	,'04'},;
				{'X3_CAMPO'		, 'ADK_CNPJ'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 14}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "CNPJ"}				, {'X3_TITSPA'	, "CNPJ"},;
				{'X3_TITENG'	, "CNPJ"}				, {'X3_DESCRIC'	, "CNPJ da unidade"},;
				{'X3_DESCSPA'	, "CNPJ da unidade"}				, {'X3_DESCENG'	, "CNPJ da unidade"},;
				{'X3_PICTURE'	, "@R 99.999.999/9999-99"}					, {'X3_VALID'	, "Vazio().Or.(Cgc(M->ADK_CNPJ))"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "‚À"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
	//Help do Campo
	aPHelpPor := {"CNPJ da unidade"} //"CNPJ da unidade"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADK_CNPJ",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf     

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADK_RAZAO"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADK'}				, {'X3_ORDEM'	,'05'},;
				{'X3_CAMPO'		, 'ADK_RAZA'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 40}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Razao Social"}				, {'X3_TITSPA'	, "Razao Social"},;
				{'X3_TITENG'	, "Razao Social"}				, {'X3_DESCRIC'	, "Razao Social"},;
				{'X3_DESCSPA'	, "Razao Social"}				, {'X3_DESCENG'	, "Razao Social"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "‚À"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

	//Help do Campo
	aPHelpPor := {"Razao social da unidade"} //"Razao social da unidade"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADK_RAZAO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf 

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADK_TIPO"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADK'}				, {'X3_ORDEM'	,'06'},;
				{'X3_CAMPO'		, 'ADK_TIPO'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 01}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Tipo"}				, {'X3_TITSPA'	, "Tipo"},;
				{'X3_TITENG'	, "Tipo"}				, {'X3_DESCRIC'	, "Tipo da unidade"},;
				{'X3_DESCSPA'	, "Tipo da unidade"}				, {'X3_DESCENG'	, "Tipo da unidade"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, "Pertence('123')"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "‚À"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
 
	//Help do Campo
	aPHelpPor := {"Tipo da unidade"} //"Tipo da unidade"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADK_TIPO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf 

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADK_RESP"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADK'}				, {'X3_ORDEM'	,'07'},;
				{'X3_CAMPO'		, 'ADK_RESP'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Responsavel"}				, {'X3_TITSPA'	, "Responsavel"},;
				{'X3_TITENG'	, "Responsavel"}				, {'X3_DESCRIC'	, "Responsavel pela unidade"},;
				{'X3_DESCSPA'	, "Responsavel pela unidade"}				, {'X3_DESCENG'	, "Responsavel pela unidade"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, "Vazio().OR.ExistCpo('SA3')"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "SA3"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "‚À"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

	//Help do Campo
	aPHelpPor := {"Responsavel pela unidade"} //"Responsavel pela unidade"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADK_RESP",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADK_END"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADK'}				, {'X3_ORDEM'	,'08'},;
				{'X3_CAMPO'		, 'ADK_END'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 40}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Endereco"}				, {'X3_TITSPA'	, "Endereco"},;
				{'X3_TITENG'	, "Endereco"}				, {'X3_DESCRIC'	, "Endereco da unidade"},;
				{'X3_DESCSPA'	, "Endereco da unidade"}				, {'X3_DESCENG'	, "Endereco da unidade"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "‚À"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

	//Help do Campo
	aPHelpPor := {"Endereco da unidade"} //"Endereco da unidade"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADK_END",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADK_BAIRRO"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADK'}				, {'X3_ORDEM'	,'09'},;
				{'X3_CAMPO'		, 'ADK_BAIRRO'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 20}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Bairro"}				, {'X3_TITSPA'	, "Bairro"},;
				{'X3_TITENG'	, "Bairro"}				, {'X3_DESCRIC'	, "Bairro da unidade"},;
				{'X3_DESCSPA'	, "Bairro da unidade"}				, {'X3_DESCENG'	, "Bairro da unidade"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "‚À"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

	//Help do Campo
	aPHelpPor := {"Pais da unidade"}	//"Pais da unidade"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADK_BAIRRO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADK_MUN"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADK'}				, {'X3_ORDEM'	,'10'},;
				{'X3_CAMPO'		, 'ADK_MUN'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 15}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Municipio"}				, {'X3_TITSPA'	, "Municipio"},;
				{'X3_TITENG'	, "Municipio"}				, {'X3_DESCRIC'	, "Municipio da unidade"},;
				{'X3_DESCSPA'	, "Municipio da unidade"}				, {'X3_DESCENG'	, "Municipio da unidade"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "‚À"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

	//Help do Campo
	aPHelpPor := {"Pais da unidade"}	//"Pais da unidade"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADK_MUN",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADK_EST"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADK'}				, {'X3_ORDEM'	,'11'},;
				{'X3_CAMPO'		, 'ADK_EST'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 02}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Estado"}				, {'X3_TITSPA'	, "Estado"},;
				{'X3_TITENG'	, "Estado"}				, {'X3_DESCRIC'	, "Estado da unidade"},;
				{'X3_DESCSPA'	, "Estado da unidade"}				, {'X3_DESCENG'	, "Estado da unidade"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, "Vazio().OR.ExistCpo('SX5','12'+M->ADK_EST)"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "12"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "‚À"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, "010"}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

	//Help do Campo
	aPHelpPor := {"Pais da unidade"}	//"Pais da unidade"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADK_EST",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADK_PAIS"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADK'}				, {'X3_ORDEM'	,'12'},;
				{'X3_CAMPO'		, 'ADK_PAIS'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 03}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Pais"}				, {'X3_TITSPA'	, "Pais"},;
				{'X3_TITENG'	, "Pais"}				, {'X3_DESCRIC'	, "Pais da unidade"},;
				{'X3_DESCSPA'	, "Pais da unidade"}				, {'X3_DESCENG'	, "Pais da unidade"},;
				{'X3_PICTURE'	, "@1"}					, {'X3_VALID'	, "Vazio() .OR. ExistCpo('SYA')"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "SYA"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "‚À"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

	//Help do Campo
	aPHelpPor := {"Pais da unidade"}	//"Pais da unidade"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADK_PAIS",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADK_CEP"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADK'}				, {'X3_ORDEM'	,'13'},;
				{'X3_CAMPO'		, 'ADK_CEP'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 08}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "CEP"}				, {'X3_TITSPA'	, "CEP"},;
				{'X3_TITENG'	, "CEP"}				, {'X3_DESCRIC'	, "CEP da unidade"},;
				{'X3_DESCSPA'	, "CEP da unidade"}				, {'X3_DESCENG'	, "CEP da unidade"},;
				{'X3_PICTURE'	, "@R 99999-999"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "‚À"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
	//Help do Campo
	aPHelpPor := {"CEP da unidade"}	//"CEP da unidade"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADK_CEP",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf  

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADK_DDI"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADK'}				, {'X3_ORDEM'	,'14'},;
				{'X3_CAMPO'		, 'ADK_DDI'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "DDI"}				, {'X3_TITSPA'	, "DDI"},;
				{'X3_TITENG'	, "DDI"}				, {'X3_DESCRIC'	, "Codigo DDI"},;
				{'X3_DESCSPA'	, "Codigo DDI"}				, {'X3_DESCENG'	, "Codigo DDI"},;
				{'X3_PICTURE'	, "999999"}					, {'X3_VALID'	, "Vazio().OR.ExistCpo('ACJ',M->ADK_DDI)"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "ACJ"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, ""}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
	//Help do Campo
	aPHelpPor := {"Codigo DDI"} //"Codigo DDI"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADK_DDI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf                

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADK_DDD"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADK'}				, {'X3_ORDEM'	,'15'},;
				{'X3_CAMPO'		, 'ADK_DDD'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 03}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "DDD"}				, {'X3_TITSPA'	, "DDD"},;
				{'X3_TITENG'	, "DDD"}				, {'X3_DESCRIC'	, "Codigo DDD"},;
				{'X3_DESCSPA'	, "Codigo DDD"}			, {'X3_DESCENG'	, "Codigo DDD"},;
				{'X3_PICTURE'	, "999"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, "‚À"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

	//Help do Campo
	aPHelpPor := {"Codigo DDD"}	//"Codigo DDD"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADK_DDD",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADK_TEL"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADK'}				, {'X3_ORDEM'	,'16'},;
				{'X3_CAMPO'		, 'ADK_TEL'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 15}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Telefone"}				, {'X3_TITSPA'	, "Telefone"},;
				{'X3_TITENG'	, "Telefone"}				, {'X3_DESCRIC'	, "Telefone da unidade"},;
				{'X3_DESCSPA'	, "Telefone da unidade"}				, {'X3_DESCENG'	, "Telefone da unidade"},;
				{'X3_PICTURE'	, "@R 9999-9999"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "‚À"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
	//Help do Campo
	aPHelpPor := {"Telefone da unidade"} //"Telefone da unidade"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADK_TEL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADK_TEL2"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADK'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'ADK_TEL2'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 15}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Telefone(2)"}		, {'X3_TITSPA'	, "Telefone(2)"},;
				{'X3_TITENG'	, "Telefone(2)"}		, {'X3_DESCRIC'	, "Telefone 2 da unidade"},;
				{'X3_DESCSPA'	, "Telefone 2 da unidade"}		, {'X3_DESCENG'	, "Telefone 2 da unidade"},;
				{'X3_PICTURE'	, "@R 9999-9999"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "‚À"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

	//Help do Campo
	aPHelpPor := {"Telefone 2 da unidade"}//"Telefone 2 da unidade"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADK_TEL2",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADK_FAX"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADK'}				, {'X3_ORDEM'	,'18'},;
				{'X3_CAMPO'		, 'ADK_FAX'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 15}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Fax"}				, {'X3_TITSPA'	, "Fax"},;
				{'X3_TITENG'	, "Fax"}				, {'X3_DESCRIC'	, "Fax da unidade"},;
				{'X3_DESCSPA'	, "Fax da unidade"}				, {'X3_DESCENG'	, "Fax da unidade"},;
				{'X3_PICTURE'	, "@R 9999-9999"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "‚À"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

	//Help do Campo
	aPHelpPor := {"Fax da unidade"} //"Fax da unidade"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADK_FAX",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADK_EMAIL"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADK'}				, {'X3_ORDEM'	,'19'},;
				{'X3_CAMPO'		, 'ADK_EMAIL'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 40}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Email"}				, {'X3_TITSPA'	, "Email"},;
				{'X3_TITENG'	, "Email"}				, {'X3_DESCRIC'	, "Email da unidade"},;
				{'X3_DESCSPA'	, "Email da unidade"}				, {'X3_DESCENG'	, "Email da unidade"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "‚À"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
	//Help do Campo
	aPHelpPor := {"Email da unidade"}	//"Email da unidade"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADK_EMAIL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADK_GRUNVE"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADK'}				, {'X3_ORDEM'	,'20'},;
				{'X3_CAMPO'		, 'ADK_GRUNVE'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Grp.Unid.Ven"}				, {'X3_TITSPA'	, "Grp.Unid.Ven"},;
				{'X3_TITENG'	, "Grp.Unid.Ven"}				, {'X3_DESCRIC'	, "Grupo Unidade Vendas"},;
				{'X3_DESCSPA'	, "Grupo Unidade Vendas"}				, {'X3_DESCENG'	, "Grupo Unidade Vendas"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "‚À"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
	//Help do Campo
	aPHelpPor := {"Grupo Unidade Vendas"} //"Grupo Unidade Vendas"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADK_GRUNVE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADK_OBS"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADK'}				, {'X3_ORDEM'	,'21'},;
				{'X3_CAMPO'		, 'ADK_OBS'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 200}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Observacao"}				, {'X3_TITSPA'	, "Observacao"},;
				{'X3_TITENG'	, "Observacao"}				, {'X3_DESCRIC'	, "Observacao"},;
				{'X3_DESCSPA'	, "Observacao"}				, {'X3_DESCENG'	, "Observacao"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "‚À"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

	//Help do Campo
	aPHelpPor := {"Observacao da unidade"}	//"Observacao da unidade"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADK_OBS",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADK_MSBLQL"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADK'}				, {'X3_ORDEM'	,'22'},;
				{'X3_CAMPO'		, 'ADK_MSBLQL'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 01}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Bloqueado"}				, {'X3_TITSPA'	, "Bloqueado"},;
				{'X3_TITENG'	, "Bloqueado"}				, {'X3_DESCRIC'	, "Registro bloqueado"},;
				{'X3_DESCSPA'	, "Registro bloqueado"}				, {'X3_DESCENG'	, "Registro bloqueado"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, "pertence('12')"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, '"2"'},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "†À"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, ""}					, {'X3_VISUAL'	, ""},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, "1=Sim;2=Näo"},;
				{'X3_CBOXSPA'	, "1=Sim;2=Näo"}					, {'X3_CBOXENG'	, "1=Sim;2=Näo"},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

	//Help do Campo
	aPHelpPor := {"Registro bloqueado"}	//"Registro bloqueado"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADK_MSBLQL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADK_CEPDE"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADK'}				, {'X3_ORDEM'	,'23'},;
				{'X3_CAMPO'		, 'ADK_CEPDE'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 08}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Cep de"}				, {'X3_TITSPA'	, "Cep de"},;
				{'X3_TITENG'	, "Cep de"}				, {'X3_DESCRIC'	, "Cep de"},;
				{'X3_DESCSPA'	, "Cep de"}				, {'X3_DESCENG'	, "Cep de"},;
				{'X3_PICTURE'	, "@R 99999-999"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "‚À"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

	//Help do Campo
	aPHelpPor := {"Cep de"}	//"Cep de"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADK_CEPDE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf  

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADK_CEPATE"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADK'}				, {'X3_ORDEM'	,'24'},;
				{'X3_CAMPO'		, 'ADK_CEPATE'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 08}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Cep Ate"}				, {'X3_TITSPA'	, "Cep Ate"},;
				{'X3_TITENG'	, "Cep Ate"}				, {'X3_DESCRIC'	, "Cep Ate"},;
				{'X3_DESCSPA'	, "Cep Ate"}				, {'X3_DESCENG'	, "Cep Ate"},;
				{'X3_PICTURE'	, "@R 99999-999"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "‚À"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

	//Help do Campo
	aPHelpPor := {"Cep Ate"}	//"Cep Ate"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADK_CEPATE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf  

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ACA_TIPSUP"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ACA'}				, {'X3_ORDEM'	,'16'},;
				{'X3_CAMPO'		, 'ACA_TIPSUP'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 03}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Tip.Superior"}				, {'X3_TITSPA'	, "Tip.Superior"},;
				{'X3_TITENG'	, "Tip.Superior"}				, {'X3_DESCRIC'	, "Tipo do Superior"},;
				{'X3_DESCSPA'	, "Tipo do Superior"}				, {'X3_DESCENG'	, "Tipo do Superior"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "’A"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, ""}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

	aPHelpPor := {"Tipo do Superior"}	//"Tipo do Superior"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("ACA_TIPSUP",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADK_TIPSUP"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADK'}				, {'X3_ORDEM'	,'25'},;
				{'X3_CAMPO'		, 'ADK_TIPSUP'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 03}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Tip.Superior"}				, {'X3_TITSPA'	, "Tip.Superior"},;
				{'X3_TITENG'	, "Tip.Superior"}				, {'X3_DESCRIC'	, "Tipo do Superior"},;
				{'X3_DESCSPA'	, "Tipo do Superior"}				, {'X3_DESCENG'	, "Tipo do Superior"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "’A"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, ""}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				})
	aPHelpPor := {"Tipo do Superior"}	//"Tipo do Superior"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("ADK_TIPSUP",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
	
EndIf

SX3->(DbSetOrder(2))
SX3->(dbSetOrder(1))
SX3->(dbSeek("SUS"))
While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SUS" 
	cOrdem := SX3->X3_ORDEM     
	SX3->(dbSkip())
EndDo 
cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)

SX3->(dbSetOrder(2))
If !SX3->(DbSeek("US_TRASLA"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SUS'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'US_TRASLA'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 05}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Translado"}				, {'X3_TITSPA'	, "Translado"},;
				{'X3_TITENG'	, "Translado"}				, {'X3_DESCRIC'	, "Translado"},;
				{'X3_DESCSPA'	, "Translado"}				, {'X3_DESCENG'	, "Translado"},;
				{'X3_PICTURE'	, "99:99"}					, {'X3_VALID'	, "Vazio() .OR. AtVldHora(M->US_TRASLA,.T.)"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
	aPHelpPor := {"Tempo de locomocao ate o cliente"}	//"Tempo de locomocao ate o cliente"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PUS_TRASLAN",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)	

EndIf

SX3->(dbSetOrder(1))
SX3->(dbSeek("SA1"))
While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SA1" 
	cOrdem := SX3->X3_ORDEM     
	SX3->(dbSkip())
EndDo 

SX3->(dbSetOrder(2))
If !SX3->(DbSeek("A1_HRTRANS"))
cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SA1'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'A1_HRTRANS'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 05}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Translado"}				, {'X3_TITSPA'	, "Translado"},;
				{'X3_TITENG'	, "Translado"}				, {'X3_DESCRIC'	, "Translado"},;
				{'X3_DESCSPA'	, "Translado"}				, {'X3_DESCENG'	, "Translado"},;
				{'X3_PICTURE'	, "99:99"}					, {'X3_VALID'	, "Vazio() .OR. AtVldHora(M->A1_HRTRANS,.T.)"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
	aPHelpPor := {"Tempo de locomocao ate o cliente"} //"Tempo de locomocao ate o cliente"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PA1_HRTRANS",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)	

EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("A1_UNIDVEN"))
cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SA1'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'A1_UNIDVEN'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Un.Venda"}				, {'X3_TITSPA'	, "Un.Venda"},;
				{'X3_TITENG'	, "Un.Venda"}				, {'X3_DESCRIC'	, "Unidade de Venda"},;
				{'X3_DESCSPA'	, "Unidade de Venda"}				, {'X3_DESCENG'	, "Unidade de Venda"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, "ExistCpo('ADK')"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "ADK"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
	
	aPHelpPor := {"Unidade de Venda"}	//"Unidade de Venda"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PA1_UNIDVEN",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)	

EndIf

SX3->(dbSetOrder(1))
SX3->(dbSeek("AD8"))
While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "AD8" 
	cOrdem := SX3->X3_ORDEM     
	SX3->(dbSkip())
EndDo 

SX3->(dbSetOrder(2))
If !SX3->(DbSeek("AD8_NROPOR"))
cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AD8'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'AD8_NROPOR'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Oportunidade"}				, {'X3_TITSPA'	, "Oportunidade"},;
				{'X3_TITENG'	, "Oportunidade"}				, {'X3_DESCRIC'	, "Numero da Oportunidade"},;
				{'X3_DESCSPA'	, "Numero da Oportunidade"}				, {'X3_DESCENG'	, "Numero da Oportunidade"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "AD1"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
	aPHelpPor := {"Numero da Oportunidade"}//"Numero da Oportunidade"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PAD8_NROPOR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)	

EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("AD8_PROSPE"))
cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AD8'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'AD8_PROSPE'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Prospect"}				, {'X3_TITSPA'	, "Prospect"},;
				{'X3_TITENG'	, "Prospect"}				, {'X3_DESCRIC'	, "Prospect"},;
				{'X3_DESCSPA'	, "Prospect"}				, {'X3_DESCENG'	, "Prospect"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "SUS"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

	aPHelpPor := {"Codigo do Prospect"} //"Codigo do Prospect"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PAD8_PROSPE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)	

EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("AD8_LOJPRO"))
cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AD8'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'AD8_LOJPRO'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 02}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Loja Prosp."}				, {'X3_TITSPA'	, "Loja Prosp."},;
				{'X3_TITENG'	, "Loja Prosp."}				, {'X3_DESCRIC'	, "Loja Prosp."},;
				{'X3_DESCSPA'	, "Loja Prosp."}				, {'X3_DESCENG'	, "Loja Prosp."},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "SUS"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
	aPHelpPor := {"Loja do Prospect"}	//"Loja do Prospect"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PAD8_LOJPRO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)	

EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("AD8_EVENTO"))
cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AD8'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'AD8_EVENTO'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Cod. Evento"}				, {'X3_TITSPA'	, "Cod. Evento"},;
				{'X3_TITENG'	, "Cod. Evento"}				, {'X3_DESCRIC'	, "Cod. Evento"},;
				{'X3_DESCSPA'	, "Cod. Evento"}				, {'X3_DESCENG'	, "Cod. Evento"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, "ExistCpo('AC5')"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "AC5"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

	aPHelpPor := {"Codigo do Evento"}	//"Codigo do Evento"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PAD8_EVENTO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)	
EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("AD8_CONTAT"))
cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AD8'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'AD8_CONTAT'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Contato"}				, {'X3_TITSPA'	, "Contato"},;
				{'X3_TITENG'	, "Contato"}				, {'X3_DESCRIC'	, "Contato"},;
				{'X3_DESCSPA'	, "Contato"}				, {'X3_DESCENG'	, "Contato"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "CTOENT"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

	aPHelpPor := {"Contato da Entidade"}	//"Contato da Entidade"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PAD8_CONTAT",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)	
EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("A3_TIPSUP"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SA3'}				, {'X3_ORDEM'	,'53'},;
				{'X3_CAMPO'		, 'A3_TIPSUP'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 03}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Tip.Superior"}				, {'X3_TITSPA'	, "Tip.Superior"},;
				{'X3_TITENG'	, "Tip.Superior"}				, {'X3_DESCRIC'	, "Tipo do Superior"},;
				{'X3_DESCSPA'	, "Tipo do Superior"}				, {'X3_DESCENG'	, "Tipo do Superior"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "’A"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, ""}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, "1"}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
	//Help do Campo A3_QTCONTA
	aPHelpPor := {'Tipo do Superior'}	//"Tipo do Superior"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("A3_TIPSUP",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
	
EndIf

SX3->(dbSetOrder(1))
SX3->(dbSeek("SB1"))
While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SB1" 
	cOrdem := SX3->X3_ORDEM     
	SX3->(dbSkip())
EndDo 

SX3->(dbSetOrder(2))
If !SX3->(DbSeek("B1_PARCEI"))
cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SB1'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'B1_PARCEI'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Parceiro"}				, {'X3_TITSPA'	, "Parceiro"},;
				{'X3_TITENG'	, "Parceiro"}				, {'X3_DESCRIC'	, "Parceiro de Venda"},;
				{'X3_DESCSPA'	, "Parceiro de Venda"}				, {'X3_DESCENG'	, "Parceiro de Venda"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, "Vazio().OR.ExistCpo('AC4')"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "AC4"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, "1"}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
	aPHelpPor := {"Parceiro para o produto"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PB1_PARCEI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)	

EndIf

SX3->(dbSetOrder(1))
SX3->(dbSeek("AD2"))
While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "AD2" 
	cOrdem := SX3->X3_ORDEM     
	SX3->(dbSkip())
EndDo 

SX3->(dbSetOrder(2))
If !SX3->(DbSeek("AD2_CARGO"))
cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AD2'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'AD2_CARGO'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 55}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Cargo"}				, {'X3_TITSPA'	, "Cargo"},;
				{'X3_TITENG'	, "Cargo"}				, {'X3_DESCRIC'	, "Cargo do vendedor"},;
				{'X3_DESCSPA'	, "Cargo do vendedor"}				, {'X3_DESCENG'	, "Cargo do vendedor"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, "IF(!INCLUI,FT300CARGO(),'')"},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "šA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "V"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, "1"}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
	aPHelpPor := {"Cargo do vendedor"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PAD2_CARGO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)	

EndIf

SX3->(dbSetOrder(1))
SX3->(dbSeek("AD1"))
While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "AD1" 
	cOrdem := SX3->X3_ORDEM     
	SX3->(dbSkip())
EndDo 

SX3->(dbSetOrder(2))
If !SX3->(DbSeek("AD1_CANAL"))
cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AD1'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'AD1_CANAL'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Canal"}				, {'X3_TITSPA'	, "Canal"},;
				{'X3_TITENG'	, "Canal"}				, {'X3_DESCRIC'	, "Canal de vendas"},;
				{'X3_DESCSPA'	, "Canal de vendas"}				, {'X3_DESCENG'	, "Canal de vendas"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, "Vazio().OR.ExistCpo('ADK')"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "ADK"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, "1"}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
	aPHelpPor := {"Canal de vendas"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PAD1_CANAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)	

EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("AD1_ENCERR"))
cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AD1'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'AD1_ENCERR'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Encerramento"}				, {'X3_TITSPA'	, "Encerramento"},;
				{'X3_TITENG'	, "Encerramento"}				, {'X3_DESCRIC'	, "Codigo de Encerramento"},;
				{'X3_DESCSPA'	, "Codigo de Encerramento"}				, {'X3_DESCENG'	, "Codigo de Encerramento"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, "Vazio().OR.ExistCpo('SUN')"},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
	aPHelpPor := {"Codigo de Encerramento"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PAD1_ENCERR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)	

EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("AD1_MEMENC"))
cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AD1'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'AD1_MEMENC'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Descr.Encerr."}			, {'X3_TITSPA'	, "Descr.Encerr."},;
				{'X3_TITENG'	, "Descr.Encerr."}			, {'X3_DESCRIC'	, "Descr. de Encerramento"},;
				{'X3_DESCSPA'	, "Descr. de Encerramento"}	, {'X3_DESCENG'	, "Descr. de Encerramento"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
	aPHelpPor := {"Descricao do Encerramento"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PAD1_MEMENC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)	

EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADL_FILIAL"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADL'}				, {'X3_ORDEM'	,'01'},;
				{'X3_CAMPO'		, 'ADL_FILIAL'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, FWGETTAMFILIAL}		, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Filial"}				, {'X3_TITSPA'	, "Filial"},;
				{'X3_TITENG'	, "Filial"}				, {'X3_DESCRIC'	, "Filial do Sistema"},;
				{'X3_DESCSPA'	, "Filial do Sistema"}				, {'X3_DESCENG'	, "Filial do Sistema"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "@!"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "€€"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
	//Help do Campo ADL_FILIAL
	aPHelpPor := {"Filial do Sistema"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADL_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADL_VEND"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADL'}				, {'X3_ORDEM'	,'02'},;
				{'X3_CAMPO'		, 'ADL_VEND'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Vendedor"}				, {'X3_TITSPA'	, "Vendedor"},;
				{'X3_TITENG'	, "Vendedor"}				, {'X3_DESCRIC'	, "Código do vendedor"},;
				{'X3_DESCSPA'	, "Código do vendedor"}				, {'X3_DESCENG'	, "Código do vendedor"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "SA3"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
	
	//Help do Campo CC3_COD
	aPHelpPor := {"Código do vendedor "}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADL_VEND",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)		
EndIf              

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADL_FILENT"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADL'}				, {'X3_ORDEM'	,'03'},;
				{'X3_CAMPO'		, 'ADL_FILENT'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, FWGETTAMFILIAL}		, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Filial Ent"}			, {'X3_TITSPA'	, "Filial Ent"},;
				{'X3_TITENG'	, "Filial Ent"}			, {'X3_DESCRIC'	, "Filial da entidade"},;
				{'X3_DESCSPA'	, "Filial da entidade"}	, {'X3_DESCENG'	, "Filial da entidade"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

	//Help do Campo
	aPHelpPor := {"Filial da entidade"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADL_FILENT",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADL_ENTIDA"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADL'}				, {'X3_ORDEM'	,'04'},;
				{'X3_CAMPO'		, 'ADL_ENTIDA'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 03}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Entidade"}			, {'X3_TITSPA'	, "Entidade"},;
				{'X3_TITENG'	, "Entidade"}			, {'X3_DESCRIC'	, "Sigla da entidade"},;
				{'X3_DESCSPA'	, "Sigla da entidade"}	, {'X3_DESCENG'	, "Sigla da entidade"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

	//Help do Campo CC3_COD
	aPHelpPor := {"Tabela da Entidade"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADL_ENTIDA",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)		
EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADL_CODENT")) 
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADL'}				, {'X3_ORDEM'	,'05'},;
				{'X3_CAMPO'		, 'ADL_CODENT'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Cod Entidade"}		, {'X3_TITSPA'	, "Cod Entidade"},;
				{'X3_TITENG'	, "Cod Entidade"}		, {'X3_DESCRIC'	, "Codigo da entidade"},;
				{'X3_DESCSPA'	, "Codigo da entidade"}	, {'X3_DESCENG'	, "Codigo da entidade"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, "001"},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

	//Help do Campo CC3_COD
	aPHelpPor := {"Codigo da Entidade"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADL_CODENT",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)		
EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADL_LOJENT"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADL'}				, {'X3_ORDEM'	,'06'},;
				{'X3_CAMPO'		, 'ADL_LOJENT'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 02}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Loj.Entidade"}		, {'X3_TITSPA'	, "Loj.Entidade"},;
				{'X3_TITENG'	, "Loj.Entidade"}		, {'X3_DESCRIC'	, "Loja da entidade"},;
				{'X3_DESCSPA'	, "Loja da entidade"}	, {'X3_DESCENG'	, "Loja da entidade"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, "002"},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

	//Help do Campo CC3_COD
	aPHelpPor := {"Loja da Entidade"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADL_LOJENT",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)		
	
EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADL_CODOPO"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADL'}				, {'X3_ORDEM'	,'07'},;
				{'X3_CAMPO'		, 'ADL_CODOPO'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Cod. Oportu."}		, {'X3_TITSPA'	, "Cod. Oportu."},;
				{'X3_TITENG'	, "Cod. Oportu."}		, {'X3_DESCRIC'	, "Codigo da oportunidade"},;
				{'X3_DESCSPA'	, "Codigo da oportunidade"}				, {'X3_DESCENG'	, "Codigo da oportunidade"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
	//Help do Campo
	aPHelpPor := {"Codigo da oportunidade"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADL_CODOPO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)		
	
EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADL_CODORC"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADL'}				, {'X3_ORDEM'	,'08'},;
				{'X3_CAMPO'		, 'ADL_CODORC'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Cod. Orcam."}		, {'X3_TITSPA'	, "Cod. Orcam."},;
				{'X3_TITENG'	, "Cod. Orcam."}		, {'X3_DESCRIC'	, "Codigo do orcamento"},;
				{'X3_DESCSPA'	, "Codigo do orcamento"}, {'X3_DESCENG'	, "Codigo do orcamento"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

	//Help do Campo
	aPHelpPor := {"Codigo do orcamento"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADL_CODORC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)		
	
EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADL_CODPRO"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADL'}				, {'X3_ORDEM'	,'09'},;
				{'X3_CAMPO'		, 'ADL_CODPRO'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Cod.Proposta"}		, {'X3_TITSPA'	, "Cod.Proposta"},;
				{'X3_TITENG'	, "Cod.Proposta"}		, {'X3_DESCRIC'	, "Codigo da proposta"},;
				{'X3_DESCSPA'	, "Codigo da proposta"}	, {'X3_DESCENG'	, "Codigo da proposta"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

	//Help do Campo
	aPHelpPor := {"Codigo da proposta"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("ADL_CODPRO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)		
	
EndIf         

SX3->(DbSetOrder(2))
If SX3->(DbSeek("AD7_HORA1"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AD7'}	, {'X3_CAMPO'		, 'AD7_HORA1'},;
				{'X3_TRIGGER'	, "S"}})				
EndIf

SX3->(dbSetOrder(1))
SX3->(dbSeek("ACH"))
While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "ACH" 
	cOrdem := SX3->X3_ORDEM     
	SX3->(dbSkip())
EndDo 

SX3->(dbSetOrder(2))
If !SX3->(DbSeek("ACH_FATANU"))
cOrdem	:= Val(RetAsc(SX3->X3_ORDEM,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ACH'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'ACH_FATANU'}			, {'X3_TIPO'	,'N'},;
				{'X3_TAMANHO'	, 14}					, {'X3_DECIMAL'	, 2},;
				{'X3_TITULO'	, "Faturamento"}				, {'X3_TITSPA'	, "Faturamento"},;
				{'X3_TITENG'	, "Faturamento"}				, {'X3_DESCRIC'	, "Faturamento Anual"},;
				{'X3_DESCSPA'	, "Faturamento Anual"}				, {'X3_DESCENG'	, "Faturamento Anual"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
	//Help do Campo ACH_FATANU
	aPHelpPor := {"Faturamento Anual do Suspect"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PACH_FATANU",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)		
EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ACH_QTFUNC"))
cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ACH'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'ACH_QTFUNC'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 01}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Funcionários"}				, {'X3_TITSPA'	, "Funcionários"},;
				{'X3_TITENG'	, "Funcionários"}				, {'X3_DESCRIC'	, "Quant. de funcionários"},;
				{'X3_DESCSPA'	, "Quant. de funcionários"}				, {'X3_DESCENG'	, "Quant. de funcionários"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, "Pertence('012345')"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, "0= < 50;1= 51 a 200;2= 201 a 500;3= 501 a 1000;4= 1001 a 5000;5= > 5000"},;
				{'X3_CBOXSPA'	, "0= < 50;1= 51 a 200;2= 201 a 500;3= 501 a 1000;4= 1001 a 5000;5= > 5000"}					, {'X3_CBOXENG'	, "0= < 50;1= 51 a 200;2= 201 a 500;3= 501 a 1000;4= 1001 a 5000;5= > 5000"},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
	//Help do Campo ACH_QTFUNC
	aPHelpPor := {"Quantidade de funcionários ",;
				  "do Suspect"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PACH_QTFUNC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)		
EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ACH_PAIS"))
cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ACH'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'ACH_PAIS'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 03}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "País"}				, {'X3_TITSPA'	, "País"},;
				{'X3_TITENG'	, "País"}				, {'X3_DESCRIC'	, "País do Suspect"},;
				{'X3_DESCSPA'	, "País do Suspect"}	, {'X3_DESCENG'	, "País do Suspect"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, "Vazio() .OR. ExistCpo('SYA',M->ACH_PAIS)"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "SYA"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
	//Help do Campo ACH_PAIS
	aPHelpPor := {"País do Suspect"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PACH_PAIS",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)		
EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ACH_MIDIA"))
cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ACH'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'ACH_MIDIA'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Mídia"}				, {'X3_TITSPA'	, "Mídia"},;
				{'X3_TITENG'	, "Mídia"}				, {'X3_DESCRIC'	, "Mídia pela qual o Suspect conheceu a marca"},;
				{'X3_DESCSPA'	, "Mídia pela qual o Suspect conheceu a marca"}				, {'X3_DESCENG'	, "Mídia pela qual o Suspect conheceu a marca"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, "Vazio() .OR. ExistCpo('SUH',M->ACH_MIDIA)"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "SUH"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
	//Help do Campo ACH_MIDIA
	aPHelpPor := {"Mídia pela qual o Suspect",;
				  " conheceu a marca"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PACH_MIDIA",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf 

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ACH_OBS"))
cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ACH'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'ACH_OBS'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 250}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Observacao"}				, {'X3_TITSPA'	, "Observacao"},;
				{'X3_TITENG'	, "Observacao"}				, {'X3_DESCRIC'	, "Observacao"},;
				{'X3_DESCSPA'	, "Observacao"}				, {'X3_DESCENG'	, "Observacao"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

	//Help do Campo ACH_MIDIA
	aPHelpPor := {"Descricao do motivo da   ",;
				  "desqualificacao. "}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PACH_OBS",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf 

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ACH_MOTIVO"))
cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ACH'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'ACH_MOTIVO'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, TamSx3("X5_CHAVE")[1]}, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Motivo Desq."}				, {'X3_TITSPA'	, "Motivo Desq."},;
				{'X3_TITENG'	, "Motivo Desq."}				, {'X3_DESCRIC'	, "Motivo da desqualificacao"},;
				{'X3_DESCSPA'	, "Motivo da desqualificacao"}				, {'X3_DESCENG'	, "Motivo da desqualificacao"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, "Vazio() .OR. ExistCpo('SX5','A6'+M->ACH_MOTIVO)"},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
	//Help do Campo ACH_MOTIVO
	aPHelpPor := {"Motivo de desqualificacao  ",;
				  "do Suspect"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PACH_MOTIVO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)		
EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ACH_CONCOR"))
cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ACH'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'ACH_CONCOR'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Concorrente"}		, {'X3_TITSPA'	, "Concorrente"},;
				{'X3_TITENG'	, "Concorrente"}		, {'X3_DESCRIC'	, "Codigo do Concorrente"},;
				{'X3_DESCSPA'	, "Codigo do Concorrente"}	, {'X3_DESCENG'	, "Codigo do Concorrente"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, "Vazio() .OR. ExistCpo('AC3')"},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "AC3"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
	//Help do Campo ACH_CONCOR
	aPHelpPor := {"Codigo do concorrente pa-",;
				  "ra este suspect. "}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PACH_CONCOR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf 

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ACH_VEND"))
cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ACH'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'ACH_VEND'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Vendedor"}			, {'X3_TITSPA'	, "Vendedor"},;
				{'X3_TITENG'	, "Vendedor"}			, {'X3_DESCRIC'	, "Codigo do Vendedor"},;
				{'X3_DESCSPA'	, "Codigo do Vendedor"}	, {'X3_DESCENG'	, "Codigo do Vendedor"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, "Vazio() .OR. ExistCpo('SA3')"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "SA3"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
	//Help do Campo ACH_VEND
	aPHelpPor := {"Codigo do vendedor associ-",;
				  "ado a este suspect. "}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PACH_VEND",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf 

SX3->(dbSetOrder(1))
SX3->(dbSeek("SUS"))
While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SUS" 
	cOrdem := SX3->X3_ORDEM     
	SX3->(dbSkip())
EndDo 

SX3->(dbSetOrder(2))
If !SX3->(DbSeek("US_FATANU"))
cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SUS'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'US_FATANU'}			, {'X3_TIPO'	,'N'},;
				{'X3_TAMANHO'	, 14}					, {'X3_DECIMAL'	, 2},;
				{'X3_TITULO'	, "Faturamento"}		, {'X3_TITSPA'	, "Faturamento"},;
				{'X3_TITENG'	, "Faturamento"}		, {'X3_DESCRIC'	, "Faturamento Anual"},;
				{'X3_DESCSPA'	, "Faturamento Anual"}	, {'X3_DESCENG'	, "Faturamento Anual"},;
				{'X3_PICTURE'	, "@E 999,999,999.99"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, "1"}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
	
	//Help do Campo US_FATANU
	aPHelpPor := {"Faturamento Anual do ",;
				  "Prospect"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PUS_FATANU",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("US_QTFUNC"))
cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SUS'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'US_QTFUNC'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 01}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Funcionários"}		, {'X3_TITSPA'	, "Funcionários"},;
				{'X3_TITENG'	, "Funcionários"}		, {'X3_DESCRIC'	, "Quant. de funcionários"},;
				{'X3_DESCSPA'	, "Quant. de funcionários"}	, {'X3_DESCENG'	, "Quant. de funcionários"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, 'Pertence(012345)'},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, "1"}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
	//Help do Campo US_QTFUNC
	aPHelpPor := {"Quantidade de funcionários",;
				  " do Prospect"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PUS_QTFUNC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("US_PAIS"))
cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SUS'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'US_PAIS'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 03}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "País"}				, {'X3_TITSPA'	, "País"},;
				{'X3_TITENG'	, "País"}				, {'X3_DESCRIC'	, "País do Prospect"},;
				{'X3_DESCSPA'	, "País do Prospect"}	, {'X3_DESCENG'	, "País do Prospect"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, "Vazio() .or. ExistCpo('SYA',M->US_PAIS)"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "SYA"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, "1"}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
	//Help do Campo US_PAIS
	aPHelpPor := {"Número da autenticação bancária",;
	               " do documento de arrecadação."}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PUS_PAIS",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)		
EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("US_MIDIA"))
cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SUS'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'US_MIDIA'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Mídia"}				, {'X3_TITSPA'	, "Mídia"},;
				{'X3_TITENG'	, "Mídia"}				, {'X3_DESCRIC'	, "Mídia de conhecimento"},;
				{'X3_DESCSPA'	, "Mídia de conhecimento"}				, {'X3_DESCENG'	, "Mídia de conhecimento"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, "Vazio() .OR. ExistCpo('SUH',M->US_MIDIA)"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, "1"}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
	//Help do Campo ACH_MIDIA
	aPHelpPor := {"Mídia pela qual o Suspect",;
				  " conheceu a marca"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PUS_MIDIA",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf 

SX3->(dbSetOrder(1))
SX3->(dbSeek("AD1"))
While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "AD1" 
	cOrdem := SX3->X3_ORDEM     
	SX3->(dbSkip())
EndDo

SX3->(dbSetOrder(2))
If !SX3->(DbSeek("AD1_COMUNI"))
cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AD1'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'AD1_COMUNI'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Comunicacao"}		, {'X3_TITSPA'	, "Comunicacao"},;
				{'X3_TITENG'	, "Comunicacao"}		, {'X3_DESCRIC'	, "Tipo de Comunicacao"},;
				{'X3_DESCSPA'	, "Tipo de Comunicacao"}, {'X3_DESCENG'	, "Tipo de Comunicacao"},;
				{'X3_PICTURE'	, "999999"}					, {'X3_VALID'	, "Vazio() .OR. ExistCpo('SUL',M->AD1_COMUNI)"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "SUL"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
	//Help do Campo US_FATANU
	aPHelpPor := {"Tipo de comunicacao  "}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PAD1_COMUNI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

If SX3->(DbSeek("U5_CODCONT"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AD1'}				, {'X3_CAMPO'		, 'AD1_COMUNI'}	,;
				{'X3_VALID'	, "Tk070Cod(M->U5_CODCONT)"}, {'X3_VISUAL'	, "A"},;	
				{'X3_WHEN'	, "INCLUI"};
				})
EndIf

SX3->(dbSetOrder(1))
SX3->(dbSeek("SB1"))
While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SB1" 
	cOrdem := SX3->X3_ORDEM     
	SX3->(dbSkip())
EndDo 

SX3->(dbSetOrder(2))
If !SX3->(DbSeek("B1_PARCEI"))
cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SB1'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'B1_PARCEI'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Parceiro"}				, {'X3_TITSPA'	, "Parceiro"},;
				{'X3_TITENG'	, "Parceiro"}				, {'X3_DESCRIC'	, "Parceiro de Venda"},;
				{'X3_DESCSPA'	, "Parceiro de Venda"}				, {'X3_DESCENG'	, "Parceiro de Venda"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, "Vazio().OR.ExistCpo('AC4')"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "AC4"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, "1"}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})	
		
	aPHelpPor := {"Parceiro para o produto"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PB1_PARCEI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)	

EndIf

SX3->(dbSetOrder(1))
SX3->(dbSeek("AD2"))
While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "AD2" 
	cOrdem := SX3->X3_ORDEM     
	SX3->(dbSkip())
EndDo 

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("AD2_CARGO"))
cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AD2'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'AD2_CARGO'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 55}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Cargo"}				, {'X3_TITSPA'	, "Cargo"},;
				{'X3_TITENG'	, "Cargo"}				, {'X3_DESCRIC'	, "Cargo do vendedor"},;
				{'X3_DESCSPA'	, "Cargo do vendedor"}	, {'X3_DESCENG'	, "Cargo do vendedor"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, "IF(!INCLUI,FT300CARGO(),'')"},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "šA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "V"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, "Ft500Cargo(AD2->AD2_VEND)"}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, "1"}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
	aPHelpPor := {"Cargo do vendedor"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PAD2_CARGO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)	

EndIf

SX3->(dbSetOrder(1))
SX3->(dbSeek("AD1"))
While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "AD1" 
	cOrdem := SX3->X3_ORDEM     
	SX3->(dbSkip())
EndDo 

SX3->(dbSetOrder(2))
If !SX3->(DbSeek("AD1_CANAL"))
cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AD1'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'AD1_CANAL'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Canal"}				, {'X3_TITSPA'	, "Canal"},;
				{'X3_TITENG'	, "Canal"}				, {'X3_DESCRIC'	, "Canal de vendas"},;
				{'X3_DESCSPA'	, "Canal de vendas"}				, {'X3_DESCENG'	, "Canal de vendas"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, "Vazio().OR.ExistCpo('ADK')"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "ADK"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, "1"}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

	aPHelpPor := {"Canal de vendas"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PAD1_CANAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)	

EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("AD1_ENCERR"))
cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AD1'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'AD1_ENCERR'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Encerramento"}				, {'X3_TITSPA'	, "Encerramento"},;
				{'X3_TITENG'	, "Encerramento"}				, {'X3_DESCRIC'	, "Codigo de Encerramento"},;
				{'X3_DESCSPA'	, "Codigo de Encerramento"}				, {'X3_DESCENG'	, "Codigo de Encerramento"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, "Vazio().OR.ExistCpo('ADK')"},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "SUN"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, "1"}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
	aPHelpPor := {"Codigo de Encerramento"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PAD1_ENCERR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)	

EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("AD1_MEMENC"))
cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AD1'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'AD1_MEMENC'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Descr.Encerr."}				, {'X3_TITSPA'	, "Descr.Encerr."},;
				{'X3_TITENG'	, "Descr.Encerr."}				, {'X3_DESCRIC'	, "Descr. de Encerramento"},;
				{'X3_DESCSPA'	, "Descr. de Encerramento"}				, {'X3_DESCENG'	, "Descr. de Encerramento"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
	aPHelpPor := {"Descricao do Encerramento"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PAD1_MEMENC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)	

EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADL_FILIAL"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADL'}				, {'X3_ORDEM'	,'01'},;
				{'X3_CAMPO'		, 'ADL_FILIAL'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, FWGETTAMFILIAL}		, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Filial"}				, {'X3_TITSPA'	, "Filial"},;
				{'X3_TITENG'	, "Filial"}				, {'X3_DESCRIC'	, "Filial do Sistema"},;
				{'X3_DESCSPA'	, "Filial do Sistema"}	, {'X3_DESCENG'	, "Filial do Sistema"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "€€"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
	//Help do Campo ADL_FILIAL
	aPHelpPor := {"Filial do Sistema"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADL_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADL_VEND"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADL'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'ADL_VEND'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Vendedor"}				, {'X3_TITSPA'	, "Vendedor"},;
				{'X3_TITENG'	, "Vendedor"}				, {'X3_DESCRIC'	, "Código do vendedor"},;
				{'X3_DESCSPA'	, "Código do vendedor"}				, {'X3_DESCENG'	, "Código do vendedor"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "SA3"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
	//Help do Campo CC3_COD
	aPHelpPor := {"Código do vendedor "}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADL_VEND",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)		
EndIf              

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADL_FILENT"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADL'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'ADL_FILENT'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, FWGETTAMFILIAL}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Filial Ent"}				, {'X3_TITSPA'	, "Filial Ent"},;
				{'X3_TITENG'	, "Filial Ent"}				, {'X3_DESCRIC'	, "Filial da entidade"},;
				{'X3_DESCSPA'	, "Filial da entidade"}				, {'X3_DESCENG'	, "Filial da entidade"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
	//Help do Campo
	aPHelpPor := {"Filial da entidade"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADL_FILENT",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADL_ENTIDA"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADL'}				, {'X3_ORDEM'	,'04'},;
				{'X3_CAMPO'		, 'ADL_ENTIDA'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 03}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Entidade"}				, {'X3_TITSPA'	, "Entidade"},;
				{'X3_TITENG'	, "Entidade"}				, {'X3_DESCRIC'	, "Sigla da entidade"},;
				{'X3_DESCSPA'	, "Sigla da entidade"}				, {'X3_DESCENG'	, "Sigla da entidade"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

	//Help do Campo CC3_COD
	aPHelpPor := {"Tabela da Entidade"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADL_ENTIDA",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)		
EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADL_CODENT"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADL'}				, {'X3_ORDEM'	,'05'},;
				{'X3_CAMPO'		, 'ADL_CODENT'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Cod Entidade"}				, {'X3_TITSPA'	, "Cod Entidade"},;
				{'X3_TITENG'	, "Cod Entidade"}				, {'X3_DESCRIC'	, "Cod Entidade"},;
				{'X3_DESCSPA'	, "Cod Entidade"}				, {'X3_DESCENG'	, "Cod Entidade"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, "001"},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
	//Help do Campo CC3_COD
	aPHelpPor := {"Codigo da Entidade"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADL_CODENT",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)		
EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADL_LOJENT"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADL'}				, {'X3_ORDEM'	,'06'},;
				{'X3_CAMPO'		, 'ADL_LOJENT'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 02}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Loj.Entidade"}				, {'X3_TITSPA'	, "Loj.Entidade"},;
				{'X3_TITENG'	, "Loj.Entidade"}				, {'X3_DESCRIC'	, "Loj.Entidade"},;
				{'X3_DESCSPA'	, "Loj.Entidade"}				, {'X3_DESCENG'	, "Loj.Entidade"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, "002"},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
	//Help do Campo CC3_COD
	aPHelpPor := {"Loja da Entidade"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADL_LOJENT",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)		
	
EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADL_CODOPO")) .OR. (SX3->X3_TAMANHO <> 8)
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADL'}				, {'X3_ORDEM'	,'07'},;
				{'X3_CAMPO'		, 'ADL_CODOPO'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 08}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Cod. Oportu."}				, {'X3_TITSPA'	, "Cod. Oportu."},;
				{'X3_TITENG'	, "Cod. Oportu."}				, {'X3_DESCRIC'	, "Cod. Oportu."},;
				{'X3_DESCSPA'	, "Cod. Oportu."}				, {'X3_DESCENG'	, "Cod. Oportu."},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
	//Help do Campo
	aPHelpPor := {"Codigo da oportunidade"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADL_CODOPO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)		
	
EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADL_CODORC"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADL'}				, {'X3_ORDEM'	,'08'},;
				{'X3_CAMPO'		, 'ADL_CODORC'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Cod. Orcam."}				, {'X3_TITSPA'	, "Cod. Orcam."},;
				{'X3_TITENG'	, "Cod. Orcam."}				, {'X3_DESCRIC'	, "Cod. Orcam."},;
				{'X3_DESCSPA'	, "Cod. Orcam."}				, {'X3_DESCENG'	, "Cod. Orcam."},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

	//Help do Campo
	aPHelpPor := {"Codigo do orcamento"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADL_CODORC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)		
	
EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADL_CODPRO"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADL'}				, {'X3_ORDEM'	,'09'},;
				{'X3_CAMPO'		, 'ADL_CODPRO'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Cod.Proposta"}				, {'X3_TITSPA'	, "Cod.Proposta"},;
				{'X3_TITENG'	, "Cod.Proposta"}				, {'X3_DESCRIC'	, "Cod.Proposta"},;
				{'X3_DESCSPA'	, "Cod.Proposta"}				, {'X3_DESCENG'	, "Cod.Proposta"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
	//Help do Campo
	aPHelpPor := {"Codigo da proposta"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("ADL_CODPRO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)		
	
EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADL_NIVE01"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADL'}				, {'X3_ORDEM'	,'10'},;
				{'X3_CAMPO'		, 'ADL_NIVE01'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 30}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Nivel 01"}				, {'X3_TITSPA'	, "Nivel 01"},;
				{'X3_TITENG'	, "Nivel 01"}				, {'X3_DESCRIC'	, "Nivel 01"},;
				{'X3_DESCSPA'	, "Nivel 01"}				, {'X3_DESCENG'	, "Nivel 01"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
	
EndIf    

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADL_NIVE02"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADL'}				, {'X3_ORDEM'	,'11'},;
				{'X3_CAMPO'		, 'ADL_NIVE02'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 30}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Nivel 02"}				, {'X3_TITSPA'	, "Nivel 02"},;
				{'X3_TITENG'	, "Nivel 02"}				, {'X3_DESCRIC'	, "Nivel 02"},;
				{'X3_DESCSPA'	, "Nivel 02"}				, {'X3_DESCENG'	, "Nivel 02"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
EndIf    

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADL_NIVE03"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADL'}				, {'X3_ORDEM'	,'12'},;
				{'X3_CAMPO'		, 'ADL_NIVE03'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 30}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Nivel 03"}				, {'X3_TITSPA'	, "Nivel 03"},;
				{'X3_TITENG'	, "Nivel 03"}				, {'X3_DESCRIC'	, "Nivel 03"},;
				{'X3_DESCSPA'	, "Nivel 03"}				, {'X3_DESCENG'	, "Nivel 03"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
	
EndIf   

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADL_NIVE04"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADL'}				, {'X3_ORDEM'	,'13'},;
				{'X3_CAMPO'		, 'ADL_NIVE04'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 30}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Nivel 04"}				, {'X3_TITSPA'	, "Nivel 04"},;
				{'X3_TITENG'	, "Nivel 04"}				, {'X3_DESCRIC'	, "Nivel 04"},;
				{'X3_DESCSPA'	, "Nivel 04"}				, {'X3_DESCENG'	, "Nivel 04"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})	
EndIf  

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADL_NIVE05"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADL'}				, {'X3_ORDEM'	,'14'},;
				{'X3_CAMPO'		, 'ADL_NIVE05'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 30}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Nivel 05"}				, {'X3_TITSPA'	, "Nivel 05"},;
				{'X3_TITENG'	, "Nivel 05"}				, {'X3_DESCRIC'	, "Nivel 05"},;
				{'X3_DESCSPA'	, "Nivel 05"}				, {'X3_DESCENG'	, "Nivel 05"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})		
EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADL_NIVE06"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADL'}				, {'X3_ORDEM'	,'15'},;
				{'X3_CAMPO'		, 'ADL_NIVE06'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 30}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Nivel 06"}				, {'X3_TITSPA'	, "Nivel 06"},;
				{'X3_TITENG'	, "Nivel 06"}				, {'X3_DESCRIC'	, "Nivel 06"},;
				{'X3_DESCSPA'	, "Nivel 06"}				, {'X3_DESCENG'	, "Nivel 06"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})		
EndIf     

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADL_NIVE07"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADL'}				, {'X3_ORDEM'	,'16'},;
				{'X3_CAMPO'		, 'ADL_NIVE07'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 30}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Nivel 07"}				, {'X3_TITSPA'	, "Nivel 07"},;
				{'X3_TITENG'	, "Nivel 07"}				, {'X3_DESCRIC'	, "Nivel 07"},;
				{'X3_DESCSPA'	, "Nivel 07"}				, {'X3_DESCENG'	, "Nivel 07"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})		
EndIf
       
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADL_NIVE08"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADL'}				, {'X3_ORDEM'	,'17'},;
				{'X3_CAMPO'		, 'ADL_NIVE08'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Nivel 08"}				, {'X3_TITSPA'	, "Nivel 08"},;
				{'X3_TITENG'	, "Nivel 08"}				, {'X3_DESCRIC'	, "Nivel 08"},;
				{'X3_DESCSPA'	, "Nivel 08"}				, {'X3_DESCENG'	, "Nivel 08"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})	

EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADL_NIVE09"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADL'}				, {'X3_ORDEM'	,'18'},;
				{'X3_CAMPO'		, 'ADL_NIVE09'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Nivel 09"}				, {'X3_TITSPA'	, "Nivel 09"},;
				{'X3_TITENG'	, "Nivel 09"}				, {'X3_DESCRIC'	, "Nivel 09"},;
				{'X3_DESCSPA'	, "Nivel 09"}				, {'X3_DESCENG'	, "Nivel 09"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
	
EndIf    

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADL_NIVE10"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADL'}				, {'X3_ORDEM'	,'19'},;
				{'X3_CAMPO'		, 'ADL_NIVE10'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 30}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Nivel 10"}				, {'X3_TITSPA'	, "Nivel 10"},;
				{'X3_TITENG'	, "Nivel 10"}				, {'X3_DESCRIC'	, "Nivel 10"},;
				{'X3_DESCSPA'	, "Nivel 10"}				, {'X3_DESCENG'	, "Nivel 10"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADL_NIVE11"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADL'}				, {'X3_ORDEM'	,'20'},;
				{'X3_CAMPO'		, 'ADL_NIVE11'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 30}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Nivel 11"}				, {'X3_TITSPA'	, "Nivel 11"},;
				{'X3_TITENG'	, "Nivel 11"}				, {'X3_DESCRIC'	, "Nivel 11"},;
				{'X3_DESCSPA'	, "Nivel 11"}				, {'X3_DESCENG'	, "Nivel 11"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADL_NIVE12"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADL'}				, {'X3_ORDEM'	,'21'},;
				{'X3_CAMPO'		, 'ADL_NIVE12'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 30}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Nivel 12"}				, {'X3_TITSPA'	, "Nivel 12"},;
				{'X3_TITENG'	, "Nivel 12"}				, {'X3_DESCRIC'	, "Nivel 12"},;
				{'X3_DESCSPA'	, "Nivel 12"}				, {'X3_DESCENG'	, "Nivel 12"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADL_NIVE13"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADL'}				, {'X3_ORDEM'	,'22'},;
				{'X3_CAMPO'		, 'ADL_NIVE13'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 30}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Nivel 13"}				, {'X3_TITSPA'	, "Nivel 13"},;
				{'X3_TITENG'	, "Nivel 13"}				, {'X3_DESCRIC'	, "Nivel 13"},;
				{'X3_DESCSPA'	, "Nivel 13"}				, {'X3_DESCENG'	, "Nivel 13"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})		
EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADL_NIVE14"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADL'}				, {'X3_ORDEM'	,'23'},;
				{'X3_CAMPO'		, 'ADL_NIVE14'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 30}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Nivel 14"}				, {'X3_TITSPA'	, "Nivel 14"},;
				{'X3_TITENG'	, "Nivel 14"}				, {'X3_DESCRIC'	, "Nivel 14"},;
				{'X3_DESCSPA'	, "Nivel 14"}				, {'X3_DESCENG'	, "Nivel 14"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADL_NIVE15"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADL'}				, {'X3_ORDEM'	,'24'},;
				{'X3_CAMPO'		, 'ADL_NIVE15'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 30}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Nivel 15"}				, {'X3_TITSPA'	, "Nivel 15"},;
				{'X3_TITENG'	, "Nivel 15"}				, {'X3_DESCRIC'	, "Nivel 15"},;
				{'X3_DESCSPA'	, "Nivel 15"}				, {'X3_DESCENG'	, "Nivel 15"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})	
EndIf

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ADL_NVLSTR"))
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADL'}				, {'X3_ORDEM'	,'25'},;
				{'X3_CAMPO'		, 'ADL_NVLSTR'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 30}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Nivel Estr."}				, {'X3_TITSPA'	, "Nivel Estr."},;
				{'X3_TITENG'	, "Nivel Estr."}				, {'X3_DESCRIC'	, "Nivel Estr."},;
				{'X3_DESCSPA'	, "Nivel Estr."}				, {'X3_DESCENG'	, "Nivel Estr."},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
EndIf

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SU4'}		,{'X3_CAMPO'		, 'U4_NSTATUS'},;
				{'X3_CONTEXT'	, "R"}})
	
SX3->(dbSetOrder(1))
SX3->(dbSeek("ACG"))
While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "ACG" 
	cOrdem := SX3->X3_ORDEM     
	SX3->(dbSkip())
EndDo 

SX3->(dbSetOrder(2))
If !SX3->(DbSeek("ACG_DESCJU"))
cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ACG'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'ACG_DESCJU'}			, {'X3_TIPO'	,'N'},;
				{'X3_TAMANHO'	, 05}					, {'X3_DECIMAL'	, 2},;
				{'X3_TITULO'	, "Desc.Juros"}			, {'X3_TITSPA'	, "Desc.Juros"},;
				{'X3_TITENG'	, "Desc.Juros"}			, {'X3_DESCRIC'	, "Desc.Juros"},;
				{'X3_DESCSPA'	, "Desc.Juros"}			, {'X3_DESCENG'	, "Desc.Juros"},;
				{'X3_PICTURE'	, "@E 99.99"}			, {'X3_VALID'	, 'Tk274DescJu()'},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "–€"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
EndIf

SX3->(dbSetOrder(1))
SX3->(dbSeek("SE1"))
While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SE1" 
	cOrdem := SX3->X3_ORDEM     
	SX3->(dbSkip())
EndDo 

SX3->(dbSetOrder(2))
If !SX3->(DbSeek("E1_DESCJUR"))
cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SE1'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'E1_DESCJUR'}			, {'X3_TIPO'	,'N'},;
				{'X3_TAMANHO'	, 05}					, {'X3_DECIMAL'	, 2},;
				{'X3_TITULO'	, "Desc.Juros"}			, {'X3_TITSPA'	, "Desc.Juros"},;
				{'X3_TITENG'	, "Desc.Juros"}			, {'X3_DESCRIC'	, "Desc.Juros"},;
				{'X3_DESCSPA'	, "Desc.Juros"}			, {'X3_DESCENG'	, "Desc.Juros"},;
				{'X3_PICTURE'	, "@E 99.99"}			, {'X3_VALID'	, 'Vazio() .Or. Positivo()'},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "–€"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
EndIf

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SU4'}				, {'X3_ORDEM'	,'41'},;
				{'X3_CAMPO'		, 'U4_SERVSLA'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 2},;
				{'X3_TITULO'	, "Servico SLA"}		, {'X3_TITSPA'	, "Servico SLA"},;
				{'X3_TITENG'	, "Servico SLA"}		, {'X3_DESCRIC'	, "Servico de SLA do grupo"},;
				{'X3_DESCSPA'	, "Servico de SLA do grupo"}, {'X3_DESCENG'	, "Servico de SLA do grupo"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "SUI"}				, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "–€"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, "8"}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SU6'}				, {'X3_ORDEM'	,'20'},;
				{'X3_CAMPO'		, 'U6_REGSLA'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Registro SLA"}		, {'X3_TITSPA'	, "Registro SLA"},;
				{'X3_TITENG'	, "Registro SLA"}		, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}				, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOALTERA}	, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
				
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKA'}				, {'X3_ORDEM'	,'01'},;
				{'X3_CAMPO'		, 'KA_FILIAL'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, FWGETTAMFILIAL}		, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Filial"}				, {'X3_TITSPA'	, "Filial"},;
				{'X3_TITENG'	, "Filial"}				, {'X3_DESCRIC'	, "Filial do Sistema"},;
				{'X3_DESCSPA'	, "Filial do Sistema"}	, {'X3_DESCENG'	, "Filial do Sistema"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, ""},;
				{'X3_CONTEXT'	, ""}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKA'}				, {'X3_ORDEM'	,'02'},;
				{'X3_CAMPO'		, 'KA_CODIGO'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Codigo"}				, {'X3_TITSPA'	, "Codigo"},;
				{'X3_TITENG'	, "Codigo"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}				, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, "999999"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, "IIF(INCLUI,GETSXENUM('SKA','KA_CODIGO'),'')"},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})				

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKA'}				, {'X3_ORDEM'	,'03'},;
				{'X3_CAMPO'		, 'KA_NOME'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 30}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Nome"}				, {'X3_TITSPA'	, "Nome"},;
				{'X3_TITENG'	, "Nome"}				, {'X3_DESCRIC'	, "Nome do modelo de atendimento"},;
				{'X3_DESCSPA'	, "Nome do modelo de atendimento"}				, {'X3_DESCENG'	, "Nome do modelo de atendimento"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})				

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKA'}				, {'X3_ORDEM'	,'04'},;
				{'X3_CAMPO'		, 'KA_ALIMAST'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 10}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Tabela cabecalho"}	, {'X3_TITSPA'	, "Tabela cabecalho"},;
				{'X3_TITENG'	, "Tabela cabecalho"}	, {'X3_DESCRIC'	, "Nome da tabela cabecalho"},;
				{'X3_DESCSPA'	, "Nome da tabela cabecalho"}	, {'X3_DESCENG'	, "Nome da tabela cabecalho"},;
				{'X3_PICTURE'	, "@X"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})				

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKA'}				, {'X3_ORDEM'	,'05'},;
				{'X3_CAMPO'		, 'KA_ALIDET'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 10}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Tabela Itens"}		, {'X3_TITSPA'	, "Tabela Itens"},;
				{'X3_TITENG'	, "Tabela Itens"}		, {'X3_DESCRIC'	, "Nome da tabela com itens do atendimento"},;
				{'X3_DESCSPA'	, "Nome da tabela com itens do atendimento"}	, {'X3_DESCENG'	, "Nome da tabela com itens do atendimento"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKA'}				, {'X3_ORDEM'	,'06'},;
				{'X3_CAMPO'		, 'KA_ABRTELA'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 50}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Abertura de Tela"}	, {'X3_TITSPA'	, "Abertura de Tela"},;
				{'X3_TITENG'	, "Abertura de Tela"}	, {'X3_DESCRIC'	, "Funcao chamada quando ocorre o evento de abertura da tela"},;
				{'X3_DESCSPA'	, "Funcao chamada quando ocorre o evento de abertura da tela"}				, {'X3_DESCENG'	, "Funcao chamada quando ocorre o evento de abertura da tela"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, 'ExistBlock(M->KA_ABRTELA)'},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKA'}				, {'X3_ORDEM'	,'07'},;
				{'X3_CAMPO'		, 'KA_CONTSEL'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 50}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Selecao do contato"}				, {'X3_TITSPA'	, "Selecao do contato"},;
				{'X3_TITENG'	, "Selecao do contato"}				, {'X3_DESCRIC'	, "Funcao chamada quando ocorre o evento de selecao do contato"},;
				{'X3_DESCSPA'	, "Funcao chamada quando ocorre o evento de selecao do contato"}				, {'X3_DESCENG'	, "Funcao chamada quando ocorre o evento de selecao do contato"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, 'ExistBlock(M->KA_CONTSEL)'},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})				

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKA'}				, {'X3_ORDEM'	,'08'},;
				{'X3_CAMPO'		, 'KA_ANTGRAV'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 50}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Antes de Gravar"}				, {'X3_TITSPA'	, "Antes de Gravar"},;
				{'X3_TITENG'	, "Antes de Gravar"}				, {'X3_DESCRIC'	, "Funcao chamada antes de gravar"},;
				{'X3_DESCSPA'	, "Funcao chamada antes de gravar"}				, {'X3_DESCENG'	, "Funcao chamada antes de gravar"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, 'ExistBlock(M->KA_ANTGRAV)'},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKA'}				, {'X3_ORDEM'	,'09'},;
				{'X3_CAMPO'		, 'KA_APOGRAV'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 50}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Apos Gravar"}		, {'X3_TITSPA'	, "Apos Gravar"},;
				{'X3_TITENG'	, "Apos Gravar"}		, {'X3_DESCRIC'	, "Funcao chamada apos gravacao"},;
				{'X3_DESCSPA'	, "Funcao chamada apos gravacao"}	, {'X3_DESCENG'	, "Funcao chamada apos gravacao"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, 'ExistBlock(M->KA_APOGRAV)'},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})				

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKA'}				, {'X3_ORDEM'	,'10'},;
				{'X3_CAMPO'		, 'KA_ENCTELA'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 50}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Fecha Tela"}				, {'X3_TITSPA'	, "Fecha Tela"},;
				{'X3_TITENG'	, "Fecha Tela"}				, {'X3_DESCRIC'	, "Funcao chamada quando ocorre o evento de encerramento da tela"},;
				{'X3_DESCSPA'	, "Funcao chamada quando ocorre o evento de encerramento da tela"}				, {'X3_DESCENG'	, "Funcao chamada quando ocorre o evento de encerramento da tela"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, 'ExistBlock(M->KA_ENCTELA)'},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})				

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKA'}				, {'X3_ORDEM'	,'11'},;
				{'X3_CAMPO'		, 'KA_PEBTNOK'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 50}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "OK Pressionado"}				, {'X3_TITSPA'	, "OK Pressionado"},;
				{'X3_TITENG'	, "OK Pressionado"}				, {'X3_DESCRIC'	, "Funcao chamada quando o botao OK e pressionado"},;
				{'X3_DESCSPA'	, "Funcao chamada quando o botao OK e pressionado"}				, {'X3_DESCENG'	, "Funcao chamada quando o botao OK e pressionado"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, 'ExistBlock(M->KA_PEBTNOK)'},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})				

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKA'}				, {'X3_ORDEM'	,'12'},;
				{'X3_CAMPO'		, 'KA_PEHIST'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 50}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Historico Pressionado"}				, {'X3_TITSPA'	, "Historico Pressionado"},;
				{'X3_TITENG'	, "Historico Pressionado"}				, {'X3_DESCRIC'	, "Funcao chamada quando o botao Historico e pressionado"},;
				{'X3_DESCSPA'	, "Funcao chamada quando o botao Historico e pressionado"}				, {'X3_DESCENG'	, "Funcao chamada quando o botao Historico e pressionado"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, 'ExistBlock(M->KA_PEHIST)'},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})				

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKA'}				, {'X3_ORDEM'	,'13'},;
				{'X3_CAMPO'		, 'KA_NMMAST'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 30}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Cabecalho"}				, {'X3_TITSPA'	, "Cabecalho"},;
				{'X3_TITENG'	, "Cabecalho"}				, {'X3_DESCRIC'	, "Nome do cabecalho de atendimento"},;
				{'X3_DESCSPA'	, "Nome do cabecalho de atendimento"}				, {'X3_DESCENG'	, "Nome do cabecalho de atendimento"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, "IF(!INCLUI,POSICIONE('SX2', 1, SKA->KA_ALIMAST, 'X2NOME()'),'')"},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, "AllTrim(SKA->KA_ALIMAST)+'-'+Posicione('SX2', 1, SKA->KA_ALIMAST, 'X2NOME()')"}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})				

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKA'}				, {'X3_ORDEM'	,'14'},;
				{'X3_CAMPO'		, 'KA_NMDET'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 30}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Detalhes"}				, {'X3_TITSPA'	, "Detalhes"},;
				{'X3_TITENG'	, "Detalhes"}				, {'X3_DESCRIC'	, "Nome dos detalhes de atendimento"},;
				{'X3_DESCSPA'	, "Nome dos detalhes de atendimento"}				, {'X3_DESCENG'	, "Nome dos detalhes de atendimento"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, "IF(!INCLUI,POSICIONE('SX2', 1, SKA->KA_ALIDET, 'X2NOME()'),'')"},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, "AllTrim(SKA->KA_ALIDET)+'-'+Posicione('SX2', 1, SKA->KA_ALIDET, 'X2NOME()')"}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})	

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKA'}				, {'X3_ORDEM'	,'15'},;
				{'X3_CAMPO'		, 'KA_CPCONT'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 10}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Campo de contato"}				, {'X3_TITSPA'	, "Campo de contato"},;
				{'X3_TITENG'	, "Campo de contato"}				, {'X3_DESCRIC'	, "Nome do Campo de contato"},;
				{'X3_DESCSPA'	, "Nome do Campo de contato"}				, {'X3_DESCENG'	, "Nome do Campo de contato"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})	

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKA'}				, {'X3_ORDEM'	,'16'},;
				{'X3_CAMPO'		, 'KA_CPNMENT'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 10}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Campo Entidade"}				, {'X3_TITSPA'	, "Campo Entidade"},;
				{'X3_TITENG'	, "Campo Entidade"}				, {'X3_DESCRIC'	, "Nome do Campo da entidade"},;
				{'X3_DESCSPA'	, "Nome do Campo da entidade"}				, {'X3_DESCENG'	, "Nome do Campo da entidade"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})				

/*
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKA'}				, {'X3_ORDEM'	,'17'},;
				{'X3_CAMPO'		, 'U5_AGBRES'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "XXXXX"}				, {'X3_TITSPA'	, "XXXXX"},;
				{'X3_TITENG'	, "XXXXX"}				, {'X3_DESCRIC'	, "YYYYY"},;
				{'X3_DESCSPA'	, "YYYYY"}				, {'X3_DESCENG'	, "YYYYY"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
*/				
				
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKA'}				, {'X3_ORDEM'	,'18'},;
				{'X3_CAMPO'		, 'KA_CPCHAVE'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 10}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Campo Chave"}				, {'X3_TITSPA'	, "Campo Chave"},;
				{'X3_TITENG'	, "Campo Chave"}				, {'X3_DESCRIC'	, "Nome do Campo da chave"},;
				{'X3_DESCSPA'	, "Nome do Campo da chave"}				, {'X3_DESCENG'	, "Nome do Campo da chave"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})				

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKA'}				, {'X3_ORDEM'	,'19'},;
				{'X3_CAMPO'		, 'KA_CPIDXCH'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 10}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Campo Indice"}				, {'X3_TITSPA'	, "Campo Indice"},;
				{'X3_TITENG'	, "Campo Indice"}				, {'X3_DESCRIC'	, "Nome do Campo do indice da entidade"},;
				{'X3_DESCSPA'	, "Nome do Campo do indice da entidade"}				, {'X3_DESCENG'	, "Nome do Campo do indice da entidade"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})				

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKA'}				, {'X3_ORDEM'	,'20'},;
				{'X3_CAMPO'		, 'KA_CPGDINI'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 10}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Campo inicializado"}				, {'X3_TITSPA'	, "Campo inicializado"},;
				{'X3_TITENG'	, "Campo inicializado"}				, {'X3_DESCRIC'	, "Campo inicializado na GetDados"},;
				{'X3_DESCSPA'	, "Campo inicializado na GetDados"}				, {'X3_DESCENG'	, "Campo inicializado na GetDados"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKA'}				, {'X3_ORDEM'	,'21'},;
				{'X3_CAMPO'		, 'KA_PEGDIT'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 10}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Altera Item"}				, {'X3_TITSPA'	, "Altera Item"},;
				{'X3_TITENG'	, "Altera Item"}				, {'X3_DESCRIC'	, "Funcao chamada quando um item altera na GetDados"},;
				{'X3_DESCSPA'	, "Funcao chamada quando um item altera na GetDados"}				, {'X3_DESCENG'	, "Funcao chamada quando um item altera na GetDados"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, 'ExistBlock(M->KA_PEGDIT)'},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})	

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKA'}				, {'X3_ORDEM'	,'22'},;
				{'X3_CAMPO'		, 'KA_CMPKEY'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 10}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Cod Campanha"}				, {'X3_TITSPA'	, "Cod Campanha"},;
				{'X3_TITENG'	, "Cod Campanha"}				, {'X3_DESCRIC'	, "Campo onde e armazenado o codigo da campanha"},;
				{'X3_DESCSPA'	, "Campo onde e armazenado o codigo da campanha"}				, {'X3_DESCENG'	, "Campo onde e armazenado o codigo da campanha"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKA'}				, {'X3_ORDEM'	,'23'},;
				{'X3_CAMPO'		, 'KA_OPCODI'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 10}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Tip Atendime"}				, {'X3_TITSPA'	, "Tip Atendime"},;
				{'X3_TITENG'	, "Tip Atendime"}				, {'X3_DESCRIC'	, "Campo onde e armazenado o tipo de Atendimento"},;
				{'X3_DESCSPA'	, "Campo onde e armazenado o tipo de Atendimento"}				, {'X3_DESCENG'	, "Campo onde e armazenado o tipo de Atendimento"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})				

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKA'}				, {'X3_ORDEM'	,'24'},;
				{'X3_CAMPO'		, 'KA_REGCOD'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 10}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Cod Atendime"}				, {'X3_TITSPA'	, "Cod Atendime"},;
				{'X3_TITENG'	, "Cod Atendime"}				, {'X3_DESCRIC'	, "Campo onde e armazenado o codigo do Atendimento"},;
				{'X3_DESCSPA'	, "Campo onde e armazenado o codigo do Atendimento"}				, {'X3_DESCENG'	, "Campo onde e armazenado o codigo do Atendimento"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})				

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKB'}				, {'X3_ORDEM'	,'01'},;
				{'X3_CAMPO'		, 'KB_FILIAL'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, FWGETTAMFILIAL}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Filial"}				, {'X3_TITSPA'	, "Filial"},;
				{'X3_TITENG'	, "Filial"}				, {'X3_DESCRIC'	, "Filial do Sistema"},;
				{'X3_DESCSPA'	, "Filial do Sistema"}				, {'X3_DESCENG'	, "Filial do Sistema"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, ""},;
				{'X3_CONTEXT'	, ""}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKB'}				, {'X3_ORDEM'	,'02'},;
				{'X3_CAMPO'		, 'KB_CODIGO'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Codigo"}				, {'X3_TITSPA'	, "Codigo"},;
				{'X3_TITENG'	, "Codigo"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}				, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, "999999"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOALTERA}		, {'X3_RELACAO'	, "IIF(INCLUI,GETSXENUM('SKB','KB_CODIGO'),'')"},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "¦+"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})	                                    

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKB'}				, {'X3_ORDEM'	,'03'},;
				{'X3_CAMPO'		, 'KB_CODTELE'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Modelo de Atendimento"}				, {'X3_TITSPA'	, "Modelo de Atendimento"},;
				{'X3_TITENG'	, "Modelo de Atendimento"}				, {'X3_DESCRIC'	, "Modelo de atendimento ao qual pertence a relacao"},;
				{'X3_DESCSPA'	, "Modelo de atendimento ao qual pertence a relacao"}				, {'X3_DESCENG'	, "Modelo de atendimento ao qual pertence a relacao"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "SKA"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})	

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKB'}				, {'X3_ORDEM'	,'04'},;
				{'X3_CAMPO'		, 'KB_CPOMAST'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 10}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Campo da tabela master"}				, {'X3_TITSPA'	, "Campo da tabela master"},;
				{'X3_TITENG'	, "Campo da tabela master"}				, {'X3_DESCRIC'	, "Campo utilizado na relacao da tabela cabecalho"},;
				{'X3_DESCSPA'	, "Campo utilizado na relacao da tabela cabecalho"}				, {'X3_DESCENG'	, "Campo utilizado na relacao da tabela cabecalho"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})	

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKB'}				, {'X3_ORDEM'	,'05'},;
				{'X3_CAMPO'		, 'KB_CPODET'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 10}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Campo da tabela itens"}	, {'X3_TITSPA'	, "Campo da tabela itens"},;
				{'X3_TITENG'	, "Campo da tabela itens"}	, {'X3_DESCRIC'	, "Campo utilizado na relacao da tabela itens"},;
				{'X3_DESCSPA'	, "Campo utilizado na relacao da tabela itens"}				, {'X3_DESCENG'	, "Campo utilizado na relacao da tabela itens"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKJ'}				, {'X3_ORDEM'	,'01'},;
				{'X3_CAMPO'		, 'KJ_FILIAL'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, FWGETTAMFILIAL}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Filial"}				, {'X3_TITSPA'	, "Filial"},;
				{'X3_TITENG'	, "Filial"}				, {'X3_DESCRIC'	, "Filial do Sistema"},;
				{'X3_DESCSPA'	, "Filial do Sistema"}				, {'X3_DESCENG'	, "Filial do Sistema"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, ""},;
				{'X3_CONTEXT'	, ""}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKJ'}				, {'X3_ORDEM'	,'02'},;
				{'X3_CAMPO'		, 'KJ_CODIGO'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Codigo do botao"}				, {'X3_TITSPA'	, "Codigo do botao"},;
				{'X3_TITENG'	, "Codigo do botao"}				, {'X3_DESCRIC'	, "Codigo do botao de toolbar"},;
				{'X3_DESCSPA'	, "Codigo do botao de toolbar"}				, {'X3_DESCENG'	, "Codigo do botao de toolbar"},;
				{'X3_PICTURE'	, "999999"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, "IIF(INCLUI,GETSXENUM('SKJ','KJ_CODIGO'),'')"},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
                                  
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKJ'}				, {'X3_ORDEM'	,'03'},;
				{'X3_CAMPO'		, 'KJ_CODTELE'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Modelo de Atendimento"}				, {'X3_TITSPA'	, "Modelo de Atendimento"},;
				{'X3_TITENG'	, "Modelo de Atendimento"}				, {'X3_DESCRIC'	, "Modelo de atendimento ao qual pertence a relacao"},;
				{'X3_DESCSPA'	, "Modelo de atendimento ao qual pertence a relacao"}				, {'X3_DESCENG'	, "Modelo de atendimento ao qual pertence a relacao"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "SKA"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKJ'}				, {'X3_ORDEM'	,'04'},;
				{'X3_CAMPO'		, 'KJ_TIPO'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 01}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Tipo do botao"}				, {'X3_TITSPA'	, "Tipo do botao"},;
				{'X3_TITENG'	, "Tipo do botao"}				, {'X3_DESCRIC'	, "Tipo do botao de toolbar"},;
				{'X3_DESCSPA'	, "Tipo do botao de toolbar"}				, {'X3_DESCENG'	, "Tipo do botao de toolbar"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, "IIF(INCLUI,'1','')"},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, "1=Superior;2=Lateral"},;
				{'X3_CBOXSPA'	, "1=Superior;2=Lateral"}					, {'X3_CBOXENG'	, "1=Superior;2=Lateral"},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})				

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKJ'}				, {'X3_ORDEM'	,'05'},;
				{'X3_CAMPO'		, 'KJ_NOME'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 30}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Nome do botao"}				, {'X3_TITSPA'	, "Nome do botao"},;
				{'X3_TITENG'	, "Nome do botao"}				, {'X3_DESCRIC'	, "Nome do botao de toolbar"},;
				{'X3_DESCSPA'	, "Nome do botao de toolbar"}				, {'X3_DESCENG'	, "Nome do botao de toolbar"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})


AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKJ'}				, {'X3_ORDEM'	,'06'},;
				{'X3_CAMPO'		, 'KJ_POSICAO'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 02}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Posicao do botao"}				, {'X3_TITSPA'	, "Posicao do botao"},;
				{'X3_TITENG'	, "Posicao do botao"}				, {'X3_DESCRIC'	, "Posicao do botao de toolbar"},;
				{'X3_DESCSPA'	, "Posicao do botao de toolbar"}				, {'X3_DESCENG'	, "Posicao do botao de toolbar"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKJ'}				, {'X3_ORDEM'	,'07'},;
				{'X3_CAMPO'		, 'KJ_AJUDA'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 200}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Texto de Ajuda"}				, {'X3_TITSPA'	, "Texto de Ajuda"},;
				{'X3_TITENG'	, "Texto de Ajuda"}				, {'X3_DESCRIC'	, "Texto de Ajuda exibido pelo botao de toolbar"},;
				{'X3_DESCSPA'	, "Texto de Ajuda exibido pelo botao de toolbar"}				, {'X3_DESCENG'	, "Texto de Ajuda exibido pelo botao de toolbar"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})				

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKJ'}				, {'X3_ORDEM'	,'08'},;
				{'X3_CAMPO'		, 'KJ_IMAGEM'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 50}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Imagem do botao"}				, {'X3_TITSPA'	, "Imagem do botao"},;
				{'X3_TITENG'	, "Imagem do botao"}				, {'X3_DESCRIC'	, "Imagem exibida pelo botao de toolbar"},;
				{'X3_DESCSPA'	, "Imagem exibida pelo botao de toolbar"}				, {'X3_DESCENG'	, "Imagem exibida pelo botao de toolbar"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})				

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKJ'}				, {'X3_ORDEM'	,'09'},;
				{'X3_CAMPO'		, 'KJ_CDBLOCK'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 20}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Funcao"}				, {'X3_TITSPA'	, "Funcao"},;
				{'X3_TITENG'	, "Funcao"}				, {'X3_DESCRIC'	, "Funcao a ser executada pelo botao de toolbar"},;
				{'X3_DESCSPA'	, "Funcao a ser executada pelo botao de toolbar"}				, {'X3_DESCENG'	, "Funcao a ser executada pelo botao de toolbar"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, "ExistBlock(M->KJ_CDBLOCK)"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKJ'}				, {'X3_ORDEM'	,'10'},;
				{'X3_CAMPO'		, 'KJ_USRLEVL'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 01}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Nível"}				, {'X3_TITSPA'	, "Nível"},;
				{'X3_TITENG'	, "Nível"}				, {'X3_DESCRIC'	, "Nível de usuario"},;
				{'X3_DESCSPA'	, "Nível de usuario"}				, {'X3_DESCENG'	, "Nível de usuario"},;
				{'X3_PICTURE'	, "9"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})


AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SU0'}				, {'X3_ORDEM'	,'36'},;
				{'X3_CAMPO'		, 'U0_CODSKA'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 10}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Atendimento"}				, {'X3_TITSPA'	, "Atendimento"},;
				{'X3_TITENG'	, "Atendimento"}				, {'X3_DESCRIC'	, "Modelo de atendimento ao qual pertence a relacao"},;
				{'X3_DESCSPA'	, "Modelo de atendimento ao qual pertence a relacao"}				, {'X3_DESCENG'	, "Modelo de atendimento ao qual pertence a relacao"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "SKA"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, "S"}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, "8"}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SU0'}				, {'X3_ORDEM'	,'37'},;
				{'X3_CAMPO'		, 'U0_DESCSKA'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 30}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Nome"}				, {'X3_TITSPA'	, "Nome"},;
				{'X3_TITENG'	, "Nome"}				, {'X3_DESCRIC'	, "Nome do Modelo de atendimento ao qual pertence a relacao"},;
				{'X3_DESCSPA'	, "Nome do Modelo de atendimento ao qual pertence a relacao"}				, {'X3_DESCENG'	, "Nome do Modelo de atendimento ao qual pertence a relacao"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, "IF(!INCLUI,POSICIONE('SKA',1,xFilial('SKA')+M->U0_CODSKA,'KA_NOME'),'')"},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "V"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, "8"}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})	

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SU0'}				, {'X3_ORDEM'	,'38'},;
				{'X3_CAMPO'		, 'U0_SERVSLA'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Servico SLA"}				, {'X3_TITSPA'	, "Servico SLA"},;
				{'X3_TITENG'	, "Servico SLA"}				, {'X3_DESCRIC'	, "Servico de SLA do grupo"},;
				{'X3_DESCSPA'	, "Servico de SLA do grupo"}				, {'X3_DESCENG'	, "Servico de SLA do grupo"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "SUI"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, "8"}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SU0'}				, {'X3_ORDEM'	,'39'},;
				{'X3_CAMPO'		, 'U0_PENDCHA'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 01}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Exibe Atend"}				, {'X3_TITSPA'	, "Exibe Atend"},;
				{'X3_TITENG'	, "Exibe Atend"}				, {'X3_DESCRIC'	, "Exibe quais chamados?"},;
				{'X3_DESCSPA'	, "Exibe quais chamados?"}				, {'X3_DESCENG'	, "Exibe quais chamados?"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, "1=Analista;2=Equipe/Analista;3=Pergunte;4=Todos"},;
				{'X3_CBOXSPA'	, "1=Analista;2=Equipe/Analista;3=Pergunte;4=Todos"}					, {'X3_CBOXENG'	, "1=Analista;2=Equipe/Analista;3=Pergunte;4=Todos"},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, "8"}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})	

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKW'}				, {'X3_ORDEM'	,'01'},;
				{'X3_CAMPO'		, 'KW_FILIAL'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, FWGETTAMFILIAL}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Filial"}				, {'X3_TITSPA'	, "Filial"},;
				{'X3_TITENG'	, "Filial"}				, {'X3_DESCRIC'	, "Filial do Sistema"},;
				{'X3_DESCSPA'	, "Filial do Sistema"}				, {'X3_DESCENG'	, "Filial do Sistema"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, ""},;
				{'X3_CONTEXT'	, ""}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})				

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKW'}				, {'X3_ORDEM'	,'02'},;
				{'X3_CAMPO'		, 'KW_CODIGO'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Cod.Workflow"}				, {'X3_TITSPA'	, "Cod.Workflow"},;
				{'X3_TITENG'	, "Cod.Workflow"}				, {'X3_DESCRIC'	, "Codigo da Workflow"},;
				{'X3_DESCSPA'	, "Codigo da Workflow"}				, {'X3_DESCENG'	, "Codigo da Workflow"},;
				{'X3_PICTURE'	, "999999"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, "IIF(INCLUI,GETSXENUM('SKW','KW_CODIGO'),'')"},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKW'}				, {'X3_ORDEM'	,'03'},;
				{'X3_CAMPO'		, 'KW_USER'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 10}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Usr Protheus"}				, {'X3_TITSPA'	, "Usr Protheus"},;
				{'X3_TITENG'	, "Usr Protheus"}				, {'X3_DESCRIC'	, "Usuario Protheus"},;
				{'X3_DESCSPA'	, "Usuario Protheus"}				, {'X3_DESCENG'	, "Usuario Protheus"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})				

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKW'}				, {'X3_ORDEM'	,'04'},;
				{'X3_CAMPO'		, 'KW_EMAIL'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 50}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "E-mail resp."}				, {'X3_TITSPA'	, "E-mail resp."},;
				{'X3_TITENG'	, "E-mail resp."}				, {'X3_DESCRIC'	, "E-mail do responsavel"},;
				{'X3_DESCSPA'	, "E-mail do responsavel"}				, {'X3_DESCENG'	, "E-mail do responsavel"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKW'}				, {'X3_ORDEM'	,'05'},;
				{'X3_CAMPO'		, 'KW_SUBJECT'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 30}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Assunto"}				, {'X3_TITSPA'	, "Assunto"},;
				{'X3_TITENG'	, "Assunto"}				, {'X3_DESCRIC'	, "Assunto do e-mail"},;
				{'X3_DESCSPA'	, "Assunto do e-mail"}				, {'X3_DESCENG'	, "Assunto do e-mail"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKW'}				, {'X3_ORDEM'	,'06'},;
				{'X3_CAMPO'		, 'KW_CODEBLK'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 200}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Bloco Codigo"}				, {'X3_TITSPA'	, "Bloco Codigo"},;
				{'X3_TITENG'	, "Bloco Codigo"}				, {'X3_DESCRIC'	, "Bloco de Codigo a executar quando o WF é respondido"},;
				{'X3_DESCSPA'	, "Bloco de Codigo a executar quando o WF é respondido"}				, {'X3_DESCENG'	, "Bloco de Codigo a executar quando o WF é respondido"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKW'}				, {'X3_ORDEM'	,'07'},;
				{'X3_CAMPO'		, 'KW_INTERID'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 10}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Cod. Interno"}				, {'X3_TITSPA'	, "Cod. Interno"},;
				{'X3_TITENG'	, "Cod. Interno"}				, {'X3_DESCRIC'	, "Codigo Interno do Workflow"},;
				{'X3_DESCSPA'	, "Codigo Interno do Workflow"}				, {'X3_DESCENG'	, "Codigo Interno do Workflow"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOALTERA}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})	

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKW'}				, {'X3_ORDEM'	,'08'},;
				{'X3_CAMPO'		, 'KW_AUTORIZ'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 01}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Autorizacao"}				, {'X3_TITSPA'	, "Autorizacao"},;
				{'X3_TITENG'	, "Autorizacao"}				, {'X3_DESCRIC'	, "Resposta do WF de Autorizacao"},;
				{'X3_DESCSPA'	, "Resposta do WF de Autorizacao"}				, {'X3_DESCENG'	, "Resposta do WF de Autorizacao"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, '0'},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, "0=Nao utiliza;1=Sim;2=Nao"},;
				{'X3_CBOXSPA'	, "0=Nao utiliza;1=Sim;2=Nao"}					, {'X3_CBOXENG'	, "0=Nao utiliza;1=Sim;2=Nao"},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKW'}				, {'X3_ORDEM'	,'09'},;
				{'X3_CAMPO'		, 'KW_OBS'}			, {'X3_TIPO'	,'M'},;
				{'X3_TAMANHO'	, 10}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Observacao"}				, {'X3_TITSPA'	, "Observacao"},;
				{'X3_TITENG'	, "Observacao"}				, {'X3_DESCRIC'	, "Observacao do aprovador"},;
				{'X3_DESCSPA'	, "Observacao do aprovador"}				, {'X3_DESCENG'	, "Observacao do aprovador"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})				

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKY'}				, {'X3_ORDEM'	,'01'},;
				{'X3_CAMPO'		, 'KY_FILIAL'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, FWGETTAMFILIAL}		, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Filial"}				, {'X3_TITSPA'	, "Filial"},;
				{'X3_TITENG'	, "Filial"}				, {'X3_DESCRIC'	, "Filial do Sistema"},;
				{'X3_DESCSPA'	, "Filial do Sistema"}				, {'X3_DESCENG'	, "Filial do Sistema"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, ""},;
				{'X3_CONTEXT'	, ""}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})				

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKY'}				, {'X3_ORDEM'	,'02'},;
				{'X3_CAMPO'		, 'KY_CODIGO'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Codigo"}				, {'X3_TITSPA'	, "Codigo"},;
				{'X3_TITENG'	, "Codigo"}				, {'X3_DESCRIC'	, "Codigo"},;
				{'X3_DESCSPA'	, "Codigo"}				, {'X3_DESCENG'	, "Codigo"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, "IIF(INCLUI,  GETSXENUM('SKY',  'KY_CODIGO'),'')"},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})				

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKY'}				, {'X3_ORDEM'	,'03'},;
				{'X3_CAMPO'		, 'KY_DESC'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 30}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Descricao"}				, {'X3_TITSPA'	, "Descricao"},;
				{'X3_TITENG'	, "Descricao"}				, {'X3_DESCRIC'	, "Descricao"},;
				{'X3_DESCSPA'	, "Descricao"}				, {'X3_DESCENG'	, "Descricao"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})	

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKY'}				, {'X3_ORDEM'	,'04'},;
				{'X3_CAMPO'		, 'KY_HTML'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 30}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Arq. Html"}				, {'X3_TITSPA'	, "Arq. Html"},;
				{'X3_TITENG'	, "Arq. Html"}				, {'X3_DESCRIC'	, "Arquivo Html"},;
				{'X3_DESCSPA'	, "Arquivo Html"}				, {'X3_DESCENG'	, "Arquivo Html"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})				

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKY'}				, {'X3_ORDEM'	,'05'},;
				{'X3_CAMPO'		, 'KY_SUBJECT'}			, {'X3_TIPO'	,'M'},;
				{'X3_TAMANHO'	, 10}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Assunto"}				, {'X3_TITSPA'	, "Assunto"},;
				{'X3_TITENG'	, "Assunto"}				, {'X3_DESCRIC'	, "Assunto"},;
				{'X3_DESCSPA'	, "Assunto"}				, {'X3_DESCENG'	, "Assunto"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})	

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKY'}				, {'X3_ORDEM'	,'06'},;
				{'X3_CAMPO'		, 'KY_BODY'}			, {'X3_TIPO'	,'M'},;
				{'X3_TAMANHO'	, 10}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Corpo Email"}				, {'X3_TITSPA'	, "Corpo Email"},;
				{'X3_TITENG'	, "Corpo Email"}				, {'X3_DESCRIC'	, "Corpo Email"},;
				{'X3_DESCSPA'	, "Corpo Email"}				, {'X3_DESCENG'	, "Corpo Email"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}}) 

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKY'}				, {'X3_ORDEM'	,'07'},;
				{'X3_CAMPO'		, 'KY_TO'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 200}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Destinatario"}				, {'X3_TITSPA'	, "Destinatario"},;
				{'X3_TITENG'	, "Destinatario"}				, {'X3_DESCRIC'	, "Destinatario do e-mail"},;
				{'X3_DESCSPA'	, "Destinatario do e-mail"}				, {'X3_DESCENG'	, "Destinatario do e-mail"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, 'A370VerFor()'},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})	

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKY'}				, {'X3_ORDEM'	,'08'},;
				{'X3_CAMPO'		, 'KY_CC'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 200}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Dest. Copiad"}				, {'X3_TITSPA'	, "Dest. Copiad"},;
				{'X3_TITENG'	, "Dest. Copiad"}				, {'X3_DESCRIC'	, "Destinatario copiado no e-mail"},;
				{'X3_DESCSPA'	, "Destinatario copiado no e-mail"}				, {'X3_DESCENG'	, "Destinatario copiado no e-mail"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, 'A370VerFor()'},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})	

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKY'}				, {'X3_ORDEM'	,'09'},;
				{'X3_CAMPO'		, 'KY_CCO'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 200}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Dest.Oculto"}				, {'X3_TITSPA'	, "Dest.Oculto"},;
				{'X3_TITENG'	, "Dest.Oculto"}				, {'X3_DESCRIC'	, "Destinatario com copia oculta no e-mail"},;
				{'X3_DESCSPA'	, "Destinatario com copia oculta no e-mail"}				, {'X3_DESCENG'	, "Destinatario com copia oculta no e-mail"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, 'A370VerFor()'},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKY'}				, {'X3_ORDEM'	,'10'},;
				{'X3_CAMPO'		, 'KY_TPWF'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Tipo de WF"}				, {'X3_TITSPA'	, "Tipo de WF"},;
				{'X3_TITENG'	, "Tipo de WF"}				, {'X3_DESCRIC'	, "Tipo de WF"},;
				{'X3_DESCSPA'	, "Tipo de WF"}				, {'X3_DESCENG'	, "Tipo de WF"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, "Pertence('12')"}					, {'X3_CBOX'	, "1=Informativo;2=Autorizacao"},;
				{'X3_CBOXSPA'	, "1=Informativo;2=Autorizacao"}					, {'X3_CBOXENG'	, "1=Informativo;2=Autorizacao"},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})				

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKY'}				, {'X3_ORDEM'	,'11'},;
				{'X3_CAMPO'		, 'KY_CBREPLY'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 200}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "AcaoResposta"}				, {'X3_TITSPA'	, "AcaoResposta"},;
				{'X3_TITENG'	, "AcaoResposta"}				, {'X3_DESCRIC'	, "Acao executada na resposta de WF"},;
				{'X3_DESCSPA'	, "Acao executada na resposta de WF"}				, {'X3_DESCENG'	, "Acao executada na resposta de WF"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, 'A370VerFor()'},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, "M->KY_TPWF=='2'"},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADW'}				, {'X3_ORDEM'	,'01'},;
				{'X3_CAMPO'		, 'ADW_FILIAL'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, FWGETTAMFILIAL}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Filial"}				, {'X3_TITSPA'	, "Filial"},;
				{'X3_TITENG'	, "Filial"}				, {'X3_DESCRIC'	, "Filial do Sistema"},;
				{'X3_DESCSPA'	, "Filial do Sistema"}				, {'X3_DESCENG'	, "Filial do Sistema"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, ""},;
				{'X3_CONTEXT'	, ""}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADW'}				, {'X3_ORDEM'	,'02'},;
				{'X3_CAMPO'		, 'ADW_CODIGO'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Codigo"}				, {'X3_TITSPA'	, "Codigo"},;
				{'X3_TITENG'	, "Codigo"}				, {'X3_DESCRIC'	, "Codigo"},;
				{'X3_DESCSPA'	, "Codigo"}				, {'X3_DESCENG'	, "Codigo"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, "IIF(INCLUI,  GETSXENUM('ADW',  'ADW_CODIGO'),'')"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADW'}				, {'X3_ORDEM'	,'03'},;
				{'X3_CAMPO'		, 'ADW_PROCES'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Processo"}				, {'X3_TITSPA'	, "Processo"},;
				{'X3_TITENG'	, "Processo"}				, {'X3_DESCRIC'	, "Processo"},;
				{'X3_DESCSPA'	, "Processo"}				, {'X3_DESCENG'	, "Processo"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, "ExistCpo('SX5','I5'+M->ADW_PROCES)"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "I5"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, "S"}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADW'}				, {'X3_ORDEM'	,'04'},;
				{'X3_CAMPO'		, 'ADW_DESCEV'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 50}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Nome"}				, {'X3_TITSPA'	, "Nome"},;
				{'X3_TITENG'	, "Nome"}				, {'X3_DESCRIC'	, "Nome"},;
				{'X3_DESCSPA'	, "Nome"}				, {'X3_DESCENG'	, "Nome"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, "IIF(!INCLUI,POSICIONE('SX5',1,xFilial('SX5')+'I5'+ADW-> ADW_PROCES,'X5DESCRI()'), '')"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, "S"}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "V"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, "IIF(!INCLUI,POSICIONE('SX5',1,xFilial('SX5')+'I5'+ADW-> ADW_PROCES,'X5DESCRI()'), '')"}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADW'}				, {'X3_ORDEM'	,'05'},;
				{'X3_CAMPO'		, 'ADW_FORMUL'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 200}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Formula"}				, {'X3_TITSPA'	, "Formula"},;
				{'X3_TITENG'	, "Formula"}				, {'X3_DESCRIC'	, "Formula"},;
				{'X3_DESCSPA'	, "Formula"}				, {'X3_DESCENG'	, "Formula"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, 'A370VerFor()'},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,'01'},;
				{'X3_CAMPO'		, 'ADE_FILIAL'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, FWGETTAMFILIAL}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Filial"}				, {'X3_TITSPA'	, "Filial"},;
				{'X3_TITENG'	, "Filial"}				, {'X3_DESCRIC'	, "Filial"},;
				{'X3_DESCSPA'	, "Filial"}				, {'X3_DESCENG'	, "Filial"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
	
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,'02'},;
				{'X3_CAMPO'		, 'ADE_CODIGO'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Chamado"}				, {'X3_TITSPA'	, "Chamado"},;
				{'X3_TITENG'	, "Chamado"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}				, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, "TKNUMERO('ADE','ADE_CODIGO')"},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
	
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,'14'},;
				{'X3_CAMPO'		, 'ADE_DATA'}			, {'X3_TIPO'	,'D'},;
				{'X3_TAMANHO'	, 08}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Dt Abertura"}				, {'X3_TITSPA'	, "Dt Abertura"},;
				{'X3_TITENG'	, "Dt Abertura"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}				, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, "@D 99/99/99"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, 'DDATABASE'},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
	
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,'15'},;
				{'X3_CAMPO'		, 'ADE_HORA'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 05}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Hr Abertura"}				, {'X3_TITSPA'	, "Hr Abertura"},;
				{'X3_TITENG'	, "Hr Abertura"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}				, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, "99:99"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOALTERA}		, {'X3_RELACAO'	, 'TIME()'},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})	

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,'12'},;
				{'X3_CAMPO'		, 'ADE_CODSB1'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 15}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Produto"}				, {'X3_TITSPA'	, "Produto"},;
				{'X3_TITENG'	, "Produto"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}				, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, "ExistCpo('SB1')"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "SB1"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, "S"}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
	
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,'13'},;
				{'X3_CAMPO'		, 'ADE_NMPROD'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 30}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Nome Produto"}				, {'X3_TITSPA'	, "Nome Produto"},;
				{'X3_TITENG'	, "Nome Produto"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}				, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOALTERA}		, {'X3_RELACAO'	, "IIF(!INCLUI,POSICIONE('SB1',1,XFILIAL('SB1') +M->ADE_CODSB1, 'B1_DESC'),'')"},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "V"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, "POSICIONE('SB1',1,XFILIAL('SB1') +ADE->ADE_CODSB1, 'B1_DESC')"}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,'28'},;
				{'X3_CAMPO'		, 'ADE_ASSUNT'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Assunto"}				, {'X3_TITSPA'	, "Assunto"},;
				{'X3_TITENG'	, "Assunto"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}				, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "TMK003"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, "S"}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,'29'},;
				{'X3_CAMPO'		, 'ADE_DESCAS'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 30}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Desc Assunto"}				, {'X3_TITSPA'	, "Desc Assunto"},;
				{'X3_TITENG'	, "Desc Assunto"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}				, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOALTERA}		, {'X3_RELACAO'	, "IIF(!INCLUI,POSICIONE('SX5',1,xFilial('SX5')+'T1'+ADE->ADE_ASSUNT,'X5DESCRI()'), '') "},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "V"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, "POSICIONE('SX5',1,xFilial('SX5')+'T1'+ADE->ADE_ASSUNT,'X5DESCRI()')"}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})				

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,'03'},;
				{'X3_CAMPO'		, 'ADE_CODCON'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Contato"}				, {'X3_TITSPA'	, "Contato"},;
				{'X3_TITENG'	, "Contato"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}				, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, "NaoVazio() .And. ExistCpo('SU5')"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "TMK002"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, "S"}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,'05'},;
				{'X3_CAMPO'		, 'ADE_ENTIDA'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 03}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Entidade"}				, {'X3_TITSPA'	, "Entidade"},;
				{'X3_TITENG'	, "Entidade"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}				, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})				
		
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,'16'},;
				{'X3_CAMPO'		, 'ADE_DESCIN'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 30}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Cod Entidade"}				, {'X3_TITSPA'	, "Cod Entidade"},;
				{'X3_TITENG'	, "Cod Entidade"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}				, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,'07'},;
				{'X3_CAMPO'		, 'ADE_CHAVE'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 25}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Cod Entidade"}				, {'X3_TITSPA'	, "Cod Entidade"},;
				{'X3_TITENG'	, "Cod Entidade"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}				, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOALTERA}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})  

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,'21'},;
				{'X3_CAMPO'		, 'ADE_MIDIA'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Cod Midia"}				, {'X3_TITSPA'	, "Cod Midia"},;
				{'X3_TITENG'	, "Cod Midia"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}				, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, "ExistCpo('SUH')"},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "SUH"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, "S"}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})		

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,'19'},;
				{'X3_CAMPO'		, 'ADE_SEVCOD'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 01}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Criticidade"}				, {'X3_TITSPA'	, "Criticidade"},;
				{'X3_TITENG'	, "Criticidade"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}				, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, "Pertence('12345')"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, "5=Crítica;4=Alta;3=Média;2=Baixa;1=Requisição de alteração de especificação"},;
				{'X3_CBOXSPA'	, "5=Crítica;4=Alta;3=Média;2=Baixa;1=Requisição de alteração de especificação"}					, {'X3_CBOXENG'	, "5=Crítica;4=Alta;3=Média;2=Baixa;1=Requisição de alteração de especificação"},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,'10'},;
				{'X3_CAMPO'		, 'ADE_DDDRET'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 02}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "DDD"}				, {'X3_TITSPA'	, "DDD"},;
				{'X3_TITENG'	, "DDD"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}				, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, "@R 99"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})				

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,'11'},;
				{'X3_CAMPO'		, 'ADE_TELRET'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 08}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Telefone"}				, {'X3_TITSPA'	, "Telefone"},;
				{'X3_TITENG'	, "Telefone"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}				, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, "@R 9999-9999"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,'17'},;
				{'X3_CAMPO'		, 'ADE_TECNIC'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Tecnico"}				, {'X3_TITSPA'	, "Tecnico"},;
				{'X3_TITENG'	, "Tecnico"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}				, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "AA1"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, "S"}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,'18'},;
				{'X3_CAMPO'		, 'ADE_NMTEC'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 30}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Nome tecnico"}				, {'X3_TITSPA'	, "Nome tecnico"},;
				{'X3_TITENG'	, "Nome tecnico"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}				, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, "IF(!INCLUI,POSICIONE('AA1',1,XFILIAL('AA1') + M->ADE_TECNIC, 'AA1_NOMTEC'),IF(!EMPTY(M-> ADE_TECNIC),AA1-> AA1_NOMTEC,''))"},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "V"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, "POSICIONE('AA1',1,XFILIAL('AA1') + ADE->ADE_TECNIC, 'AA1_NOMTEC')"}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
  		
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,'04'},;
				{'X3_CAMPO'		, 'ADE_NMCONT'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 30}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Nome contato"}				, {'X3_TITSPA'	, "Nome contato"},;
				{'X3_TITENG'	, "Nome contato"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}				, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOALTERA}		, {'X3_RELACAO'	, "IF(!INCLUI,POSICIONE('SU5',1,XFILIAL('SU5') + ADE-> ADE_CODCONT, 'U5_CONTAT'),IF(!EMPTY(M-> ADE_CODCONT),SU5->U5_CONTAT,''))"},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "V"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, "POSICIONE('SU5',1,XFILIAL('SU5') + ADE-> ADE_CODCONT, 'U5_CONTAT')"}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,'23'},;
				{'X3_CAMPO'		, 'ADE_OPERAD'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Analista"}				, {'X3_TITSPA'	, "Analista"},;
				{'X3_TITENG'	, "Analista"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}				, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOALTERA}		, {'X3_RELACAO'	, 'TKOPERADOR()'},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, "S"}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,'24'},;
				{'X3_CAMPO'		, 'ADE_NMOPER'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 30}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Nome Analist"}				, {'X3_TITSPA'	, "Nome Analist"},;
				{'X3_TITENG'	, "Nome Analist"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOALTERA}		, {'X3_RELACAO'	, "IF(!INCLUI,POSICIONE('SU7',1,XFILIAL('SU7') + M-> ADE_OPERAD, 'U7_NOME'),IF(!EMPTY(M-> ADE_OPERAD),SU7->U7_NOME,''))"},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "V"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, "POSICIONE('SU7',1,XFILIAL('SU7') + ADE-> ADE_OPERAD, 'U7_NOME')"}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,'22'},;
				{'X3_CAMPO'		, 'ADE_NMMIDI'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 30}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Nome Midia"}				, {'X3_TITSPA'	, "Nome Midia"},;
				{'X3_TITENG'	, "Nome Midia"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, "IIF(!INCLUI,POSICIONE('SUH',1,XFILIAL('SUH') + M->ADE_MIDIA, 'UH_DESC'),'')"},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, "POSICIONE('SUH',1,XFILIAL('SUH') + ADE->ADE_MIDIA, 'UH_DESC')"}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})		
	
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,'06'},;
				{'X3_CAMPO'		, 'ADE_NMENT'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Nome Entidad"}				, {'X3_TITSPA'	, "Nome Entidad"},;
				{'X3_TITENG'	, "Nome Entidad"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, "IIF(!INCLUI,POSICIONE('SX2',1,M-> ADE_ENTIDA,'X2NOME()'), '')"},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "V"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, "POSICIONE('SX2',1,ADE->ADE_ENTIDA,'X2NOME()')"}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,'08'},;
				{'X3_CAMPO'		, 'ADE_DESCCH'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 40}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Nome"}				, {'X3_TITSPA'	, "Nome"},;
				{'X3_TITENG'	, "Nome"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOALTERA}		, {'X3_RELACAO'	, "IIF(!INCLUI,TKENTIDADE(M-> ADE_ENTIDA,ADE->ADE_CHAVE,1),'')"},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "V"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, "TKENTIDADE(ADE->ADE_ENTIDA,ADE->ADE_CHAVE,1)"}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,'09'},;
				{'X3_CAMPO'		, 'ADE_EMAIL'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 40}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "E-mail"}				, {'X3_TITSPA'	, "E-mail"},;
				{'X3_TITENG'	, "E-mail"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOALTERA}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,'25'},;
				{'X3_CAMPO'		, 'ADE_GRUPO'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 02}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Equipe"}				, {'X3_TITSPA'	, "Equipe"},;
				{'X3_TITENG'	, "Equipe"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOALTERA}		, {'X3_RELACAO'	, "IIF(INCLUI, POSICIONE('SU7', 1, xFilial('SU7')+TKOPERADOR(),'U7_POSTO'),M->ADE_OPERAD)"},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})				

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,'26'},;
				{'X3_CAMPO'		, 'ADE_DESCGP'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 40}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Nome Equipe"}				, {'X3_TITSPA'	, "Nome Equipe"},;
				{'X3_TITENG'	, "Nome Equipe"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOALTERA}		, {'X3_RELACAO'	, "POSICIONE('SU0',1,xFilial('SU0')+M->ADE_GRUPO,'U0_NOME')"},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "V"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, "POSICIONE('SU0',1,xFilial('SU0')+ADE->ADE_GRUPO,'U0_NOME')"}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})	   

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,'30'},;
				{'X3_CAMPO'		, 'ADE_CHANEX'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Ch. Associad"}				, {'X3_TITSPA'	, "Ch. Associad"},;
				{'X3_TITENG'	, "Ch. Associad"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOALTERA}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})				
				
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,'31'},;
				{'X3_CAMPO'		, 'ADE_STATUS'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 01}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Status"}				, {'X3_TITSPA'	, "Status"},;
				{'X3_TITENG'	, "Status"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, "Pertence('123')"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, "IIF(INCLUI, '1','')"},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, "1=Em Aberto;2=Pendente;3=Encerrado"},;
				{'X3_CBOXSPA'	, "1=Em Aberto;2=Pendente;3=Encerrado"}					, {'X3_CBOXENG'	, "1=Em Aberto;2=Pendente;3=Encerrado"},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

SX3->(dbSetOrder(1))
SX3->(dbSeek("ADE"))
While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "ADE" 
	cOrdem := SX3->X3_ORDEM     
	SX3->(dbSkip())
EndDo 
cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'ADE_OPERAC'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 01}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Atendimento"}				, {'X3_TITSPA'	, "Atendimento"},;
				{'X3_TITENG'	, "Atendimento"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, "Pertence('12')  "},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, "1=Receptivo;2=Ativo"},;
				{'X3_CBOXSPA'	, "1=Receptivo;2=Ativo"}					, {'X3_CBOXENG'	, "1=Receptivo;2=Ativo"},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})	

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,'32'},;
				{'X3_CAMPO'		, 'ADE_PLVCHV'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 200}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Palav. Chave"}				, {'X3_TITSPA'	, "Palav. Chave"},;
				{'X3_TITENG'	, "Palav. Chave"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})	

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,'33'},;
				{'X3_CAMPO'		, 'ADE_REGSLA'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Registro SLA"}				, {'X3_TITSPA'	, "Registro SLA"},;
				{'X3_TITENG'	, "Registro SLA"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOALTERA}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})	

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,'34'},;
				{'X3_CAMPO'		, 'ADE_DTEXPI'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Data SLA"}				, {'X3_TITSPA'	, "Data SLA"},;
				{'X3_TITENG'	, "Data SLA"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})				

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,'35'},;
				{'X3_CAMPO'		, 'ADE_INCIDE'}			, {'X3_TIPO'	,'M'},;
				{'X3_TAMANHO'	, 80}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Incidente"}				, {'X3_TITSPA'	, "Incidente"},;
				{'X3_TITENG'	, "Incidente"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "V"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
			
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,'36'},;
				{'X3_CAMPO'		, 'ADE_CODINC'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Cod Incident"}				, {'X3_TITSPA'	, "Cod Incident"},;
				{'X3_TITENG'	, "Cod Incident"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})   

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,'37'},;
				{'X3_CAMPO'		, 'ADE_SEVSLA'}			, {'X3_TIPO'	,'N'},;
				{'X3_TAMANHO'	, 03}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Severid. SLA"}				, {'X3_TITSPA'	, "Severid. SLA"},;
				{'X3_TITENG'	, "Severid. SLA"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})	

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,'38'},;
				{'X3_CAMPO'		, 'ADE_CRITIC'}			, {'X3_TIPO'	,'N'},;
				{'X3_TAMANHO'	, 03}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Criticidade"}				, {'X3_TITSPA'	, "Criticidade"},;
				{'X3_TITENG'	, "Criticidade"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})	

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,'40'},;
				{'X3_CAMPO'		, 'ADE_FNC'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 15}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Codigo FNC"}				, {'X3_TITSPA'	, "Codigo FNC"},;
				{'X3_TITENG'	, "Codigo FNC"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})	

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,'39'},;
				{'X3_CAMPO'		, 'ADE_FNCFIL'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, FWGETTAMFILIAL}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Filial FNC"}				, {'X3_TITSPA'	, "Filial FNC"},;
				{'X3_TITENG'	, "Filial FNC"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})	
	
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,'41'},;
				{'X3_CAMPO'		, 'ADE_FNCREV'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 02}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Revisao FNC"}				, {'X3_TITSPA'	, "Revisao FNC"},;
				{'X3_TITENG'	, "Revisao FNC"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,'42'},;
				{'X3_CAMPO'		, 'ADE_CODCAM'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Campanha"}				, {'X3_TITSPA'	, "Campanha"},;
				{'X3_TITENG'	, "Campanha"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "SUO"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, "S"}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})	
	
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,'43'},;
				{'X3_CAMPO'		, 'ADE_DSCCAMP'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 30}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Descricao"}				, {'X3_TITSPA'	, "Descricao"},;
				{'X3_TITENG'	, "Descricao"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, "IIF(!INCLUI,POSICIONE('SUO',1,XFILIAL('SUO') + ADE->ADE_CODCAM, 'UO_DESC'),'')  "},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "V"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, "POSICIONE('SUO',1,XFILIAL('SUO') + ADE->ADE_CODCAM, 'UO_DESC')"}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
	
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,'44'},;
				{'X3_CAMPO'		, 'ADE_CODORI'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Cod. Origem"}				, {'X3_TITSPA'	, "Cod. Origem"},;
				{'X3_TITENG'	, "Cod. Origem"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, "FQNCNTAB('3',M->ADE_CODORI,.T.)"},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "QIC"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
	
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,'45'},;
				{'X3_CAMPO'		, 'ADE_NORIGE'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 25}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Origem"}				, {'X3_TITSPA'	, "Origem"},;
				{'X3_TITENG'	, "Origem"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, "IF(!INCLUI,FQNCNTAB('3',M->ADE_CODORI),'')"},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "V"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})		
	
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,'46'},;
				{'X3_CAMPO'		, 'ADE_CODEFE'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 08}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Cod. Efeitos"}				, {'X3_TITSPA'	, "Cod. Efeitos"},;
				{'X3_TITENG'	, "Cod. Efeitos"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, "FQNCNTAB('2',M->ADE_CODEFE,.T.)"},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "QIB"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, "S"}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,'47'},;
				{'X3_CAMPO'		, 'ADE_NEFEIT'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 25}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Efeitos"}				, {'X3_TITSPA'	, "Efeitos"},;
				{'X3_TITENG'	, "Efeitos"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, "IF(!INCLUI,FQNCNTAB('2',M->ADE_CODEFE),'')"},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "V"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})				

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,'48'},;
				{'X3_CAMPO'		, 'ADE_CODCAT'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 08}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Cod. Categ."}				, {'X3_TITSPA'	, "Cod. Categ."},;
				{'X3_TITENG'	, "Cod. Categ."}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, "FQNCNTAB('4',M->ADE_CODCAT,.T.)"},;
				{'X3_F3'		, "QID"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, "S"}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})	
	
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,'49'},;
				{'X3_CAMPO'		, 'ADE_NCATEG'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 25}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Categoria"}				, {'X3_TITSPA'	, "Categoria"},;
				{'X3_TITENG'	, "Categoria"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, "IF(!INCLUI,FQNCNTAB('4',M->ADE_CODCAT),'')"},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "V"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,'50'},;
				{'X3_CAMPO'		, 'ADE_CODCAU'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 08}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Cod. Causa"}				, {'X3_TITSPA'	, "Cod. Causa"},;
				{'X3_TITENG'	, "Cod. Causa"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, "FQNCNTAB('1',M->ADE_CODCAU,.T.)"},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "QIA"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, "S"}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,'51'},;
				{'X3_CAMPO'		, 'ADE_NCAUSA'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 25}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Causa"}				, {'X3_TITSPA'	, "Causa"},;
				{'X3_TITENG'	, "Causa"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, "IF(!INCLUI,FQNCNTAB('1',M->ADE_CODCAU),'')"},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "V"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})	
	
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,'52'},;
				{'X3_CAMPO'		, 'ADE_CODDEC'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Ch Desc"}				, {'X3_TITSPA'	, "Ch Desc"},;
				{'X3_TITENG'	, "Ch Desc"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
	                   
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADF'}				, {'X3_ORDEM'	,'01'},;
				{'X3_CAMPO'		, 'ADF_FILIAL'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, FWGETTAMFILIAL}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Filial"}				, {'X3_TITSPA'	, "Filial"},;
				{'X3_TITENG'	, "Filial"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, ""},;
				{'X3_CONTEXT'	, ""}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADF'}				, {'X3_ORDEM'	,'02'},;
				{'X3_CAMPO'		, 'ADF_CODIGO'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Cod Chamado"}				, {'X3_TITSPA'	, "Cod Chamado"},;
				{'X3_TITENG'	, "Cod Chamado"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, 'M->ADE_CODIGO'},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})	

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADF'}				, {'X3_ORDEM'	,'03'},;
				{'X3_CAMPO'		, 'ADF_ITEM'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 03}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Item"}				, {'X3_TITSPA'	, "Item"},;
				{'X3_TITENG'	, "Item"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
	  
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADF'}				, {'X3_ORDEM'	,'04'},;
				{'X3_CAMPO'		, 'ADF_CODSU9'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Ocorrencia"}				, {'X3_TITSPA'	, "Ocorrencia"},;
				{'X3_TITENG'	, "Ocorrencia"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, 'TK510OcoTmk()'},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "OCO"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, "S"}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})	

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADF'}				, {'X3_ORDEM'	,'05'},;
				{'X3_CAMPO'		, 'ADF_NMSU9'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 20}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Descricao"}				, {'X3_TITSPA'	, "Descricao"},;
				{'X3_TITENG'	, "Descricao"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "V"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, "POSICIONE('SU9', 2, xFilial('SU9')+ADF->ADF_CODSU9,'U9_DESC')"}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})	

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADF'}				, {'X3_ORDEM'	,'06'},;
				{'X3_CAMPO'		, 'ADF_CODSUQ'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Acao"}				, {'X3_TITSPA'	, "Acao"},;
				{'X3_TITENG'	, "Acao"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, 'TK510AcaTmk()'},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "SUR"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, "S"}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADF'}				, {'X3_ORDEM'	,'07'},;
				{'X3_CAMPO'		, 'ADF_NMSUQ'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 20}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Descricao"}				, {'X3_TITSPA'	, "Descricao"},;
				{'X3_TITENG'	, "Descricao"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "V"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, "POSICIONE('SU9', 2, xFilial('SU9')+ADF->ADF_CODSU9,'U9_DESC')"}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})				

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADF'}				, {'X3_ORDEM'	,'08'},;
				{'X3_CAMPO'		, 'ADF_CODSU7'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Analista"}				, {'X3_TITSPA'	, "Analista"},;
				{'X3_TITENG'	, "Analista"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOALTERA}		, {'X3_RELACAO'	, 'TKOPERADOR()'},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, "S"}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADF'}				, {'X3_ORDEM'	,'09'},;
				{'X3_CAMPO'		, 'ADF_NMSU7'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 30}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Nome Analist"}				, {'X3_TITSPA'	, "Nome Analist"},;
				{'X3_TITENG'	, "Nome Analist"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOALTERA}		, {'X3_RELACAO'	, "POSICIONE('SU7',1,XFILIAL('SU7') + TKOPERADOR(), 'U7_NOME') "},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, "POSICIONE('SU7',1,XFILIAL('SU7') + ADF->ADF_CODSU7, 'U7_NOME')"}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})				

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADF'}				, {'X3_ORDEM'	,'10'},;
				{'X3_CAMPO'		, 'ADF_CODSU0'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 02}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Equipe"}				, {'X3_TITSPA'	, "Equipe"},;
				{'X3_TITENG'	, "Equipe"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOALTERA}		, {'X3_RELACAO'	, "POSICIONE('SU7', 1, xFilial('SU7')+ TKOPERADOR(),'U7_POSTO')"},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, "S"}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})				

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADF'}				, {'X3_ORDEM'	,'11'},;
				{'X3_CAMPO'		, 'ADF_NMGRUP'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 40}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Nome Equipe"}				, {'X3_TITSPA'	, "Nome Equipe"},;
				{'X3_TITENG'	, "Nome Equipe"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOALTERA}		, {'X3_RELACAO'	, "POSICIONE('SU0',1,xFilial('SU0')+ POSICIONE('SU7', 1, xFilial('SU7')+ TKOPERADOR(),'U7_POSTO'),'U0_NOME') "},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "V"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADF'}				, {'X3_ORDEM'	,'12'},;
				{'X3_CAMPO'		, 'ADF_OBS'}			, {'X3_TIPO'	,'M'},;
				{'X3_TAMANHO'	, 80}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Observação"}				, {'X3_TITSPA'	, "Observação"},;
				{'X3_TITENG'	, "Observação"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOALTERA}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "V"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}}) 
	
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADF'}				, {'X3_ORDEM'	,'13'},;
				{'X3_CAMPO'		, 'ADF_CODOBS'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Cod Obs"}				, {'X3_TITSPA'	, "Cod Obs"},;
				{'X3_TITENG'	, "Cod Obs"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADF'}				, {'X3_ORDEM'	,'14'},;
				{'X3_CAMPO'		, 'ADF_DATA'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Data"}				, {'X3_TITSPA'	, "Data"},;
				{'X3_TITENG'	, "Data"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, "@D 99/99/99"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOALTERA}		, {'X3_RELACAO'	, 'DDATABASE'},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADF'}				, {'X3_ORDEM'	,'15'},;
				{'X3_CAMPO'		, 'ADF_HORA'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 05}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Hora"}				, {'X3_TITSPA'	, "Hora"},;
				{'X3_TITENG'	, "Hora"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, "99:99"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOALTERA}		, {'X3_RELACAO'	, 'TIME()'},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
	
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADF'}				, {'X3_ORDEM'	,'16'},;
				{'X3_CAMPO'		, 'ADF_FNC'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 15}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Codigo FNC"}				, {'X3_TITSPA'	, "Codigo FNC"},;
				{'X3_TITENG'	, "Codigo FNC"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOALTERA}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, ""},;
				{'X3_CONTEXT'	, ""}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
	
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADF'}				, {'X3_ORDEM'	,'17'},;
				{'X3_CAMPO'		, 'ADF_FNCREV'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 02}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Revisao FNC"}		, {'X3_TITSPA'	, "Revisao FNC"},;
				{'X3_TITENG'	, "Revisao FNC"}		, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SA1'}				, {'X3_ORDEM'	,'XX'},;
				{'X3_CAMPO'		, 'A1_PERFIL'}			, {'X3_TIPO'	,'N'},;
				{'X3_TAMANHO'	, 02}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Nota Perfil"}				, {'X3_TITSPA'	, "Nota Perfil"},;
				{'X3_TITENG'	, "Nota Perfil"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, "99"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})			

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SB1'}				, {'X3_ORDEM'	,'J2'},;
				{'X3_CAMPO'		, 'B1_PERFIL'}			, {'X3_TIPO'	,'N'},;
				{'X3_TAMANHO'	, 02}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Nota/Peso"}				, {'X3_TITSPA'	, "Nota/Peso"},;
				{'X3_TITENG'	, "Nota/Peso"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, "99"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SB1'}				, {'X3_ORDEM'	,'J3'},;
				{'X3_CAMPO'		, 'B1_CODQAD'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 13}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Dep Correcao"}				, {'X3_TITSPA'	, "Dep Correcao"},;
				{'X3_TITENG'	, "Dep Correcao"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, 'FQNCCHKCC(cFilAnt,M->B1_CODQAD)'},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "QAD"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SUQ'}				, {'X3_ORDEM'	,'10'},;
				{'X3_CAMPO'		, 'UQ_WFTEMPL'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Modelo WF"}				, {'X3_TITSPA'	, "Modelo WF"},;
				{'X3_TITENG'	, "Modelo WF"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, "VAZIO() .OR. ExistCpo('SKY')"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "SKY"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})	

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SUQ'}				, {'X3_ORDEM'	,'11'},;
				{'X3_CAMPO'		, 'UQ_REPLICA'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 01}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Replica ?"}				, {'X3_TITSPA'	, "Replica ?"},;
				{'X3_TITENG'	, "Replica ?"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, "Pertence('12 ')"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, "IIF(INCLUI,'2',UQ_REPLICA)  "},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, "1=Sim;2=Nao"},;
				{'X3_CBOXSPA'	, "1=Sim;2=Nao"}					, {'X3_CBOXENG'	, "1=Sim;2=Nao"},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})	

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKK'}				, {'X3_ORDEM'	,'01'},;
				{'X3_CAMPO'		, 'KK_FILIAL'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, FWGETTAMFILIAL}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Filial"}				, {'X3_TITSPA'	, "Filial"},;
				{'X3_TITENG'	, "Filial"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})	

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKK'}				, {'X3_ORDEM'	,'02'},;
				{'X3_CAMPO'		, 'KK_CODSU0'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 02}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Grupo"}				, {'X3_TITSPA'	, "Grupo"},;
				{'X3_TITENG'	, "Grupo"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "SU0"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKK'}				, {'X3_ORDEM'	,'03'},;
				{'X3_CAMPO'		, 'KK_CODSKQ'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Assunto"}				, {'X3_TITSPA'	, "Assunto"},;
				{'X3_TITENG'	, "Assunto"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "T1"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, "S"}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})				

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKK'}				, {'X3_ORDEM'	,'05'},;
				{'X3_CAMPO'		, 'KK_NMSKQ'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 30}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Desc Assunto"}				, {'X3_TITSPA'	, "Desc Assunto"},;
				{'X3_TITENG'	, "Desc Assunto"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, "IIF(!INCLUI,POSICIONE('SX5',1,xFilial('SX5')+'T1'+SKK-> KK_CODSKQ,'X5DESCRI()'), '')"},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "V"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, "POSICIONE('SX5',1,xFilial('SX5')+'T1'+SKK-> KK_CODSKQ,'X5DESCRI()')"}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})		

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKK'}				, {'X3_ORDEM'	,'04'},;
				{'X3_CAMPO'		, 'KK_NMSU0'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 30}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Nome Equipe"}				, {'X3_TITSPA'	, "Nome Equipe"},;
				{'X3_TITENG'	, "Nome Equipe"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, "IIF(!INCLUI,POSICIONE('SU0',1,SKK-> KK_CODSU0,'U0_NOME'), '')"},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "V"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, "POSICIONE('SU0',1,SKK-> KK_CODSU0,'U0_NOME')"}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})	

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SK5'}				, {'X3_ORDEM'	,'01'},;
				{'X3_CAMPO'		, 'K5_FILIAL'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, FWGETTAMFILIAL}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Filial"}				, {'X3_TITSPA'	, "Filial"},;
				{'X3_TITENG'	, "Filial"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, ""},;
				{'X3_CONTEXT'	, ""}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})	

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SK5'}				, {'X3_ORDEM'	,'02'},;
				{'X3_CAMPO'		, 'K5_CODIGO'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Registro SLA"}				, {'X3_TITSPA'	, "Registro SLA"},;
				{'X3_TITENG'	, "Registro SLA"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, "999999"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, "IIF(INCLUI, GETSXENUM('SK5','K5_CODIGO'),'')"},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
	
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SK5'}				, {'X3_ORDEM'	,'03'},;
				{'X3_CAMPO'		, 'K5_ITEM'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Item Reg SLA"}				, {'X3_TITSPA'	, "Item Reg SLA"},;
				{'X3_TITENG'	, "Item Reg SLA"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, "999999"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SK5'}				, {'X3_ORDEM'	,'04'},;
				{'X3_CAMPO'		, 'K5_CHAVE'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "ID do SLA"}				, {'X3_TITSPA'	, "ID do SLA"},;
				{'X3_TITENG'	, "ID do SLA"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SK5'}				, {'X3_ORDEM'	,'05'},;
				{'X3_CAMPO'		, 'K5_OBS'}			, {'X3_TIPO'	,'M'},;
				{'X3_TAMANHO'	, 10}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Observ."}				, {'X3_TITSPA'	, "Observ."},;
				{'X3_TITENG'	, "Observ."}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SK5'}				, {'X3_ORDEM'	,'06'},;
				{'X3_CAMPO'		, 'K5_DATA'}			, {'X3_TIPO'	,'D'},;
				{'X3_TAMANHO'	, 08}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Data Criacao"}				, {'X3_TITSPA'	, "Data Criacao"},;
				{'X3_TITENG'	, "Data Criacao"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SK5'}				, {'X3_ORDEM'	,'07'},;
				{'X3_CAMPO'		, 'K5_HORA'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 08}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Hora Criacao"}				, {'X3_TITSPA'	, "Hora Criacao"},;
				{'X3_TITENG'	, "Hora Criacao"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, "99:99:99"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SK5'}				, {'X3_ORDEM'	,'08'},;
				{'X3_CAMPO'		, 'K5_DTEXPIR'}			, {'X3_TIPO'	,'D'},;
				{'X3_TAMANHO'	, 08}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Data Expir."}				, {'X3_TITSPA'	, "Data Expir."},;
				{'X3_TITENG'	, "Data Expir."}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
	   	
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SK5'}				, {'X3_ORDEM'	,'09'},;
				{'X3_CAMPO'		, 'K5_HREXPIR'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 08}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Hora Expir."}				, {'X3_TITSPA'	, "Hora Expir."},;
				{'X3_TITENG'	, "Hora Expir."}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, "99:99:99"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SK5'}				, {'X3_ORDEM'	,'10'},;
				{'X3_CAMPO'		, 'K5_DTENCER'}			, {'X3_TIPO'	,'D'},;
				{'X3_TAMANHO'	, 08}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Data Encerr."}				, {'X3_TITSPA'	, "Data Encerr."},;
				{'X3_TITENG'	, "Data Encerr."}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
				
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SK5'}				, {'X3_ORDEM'	,'11'},;
				{'X3_CAMPO'		, 'K5_HRENCER'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 08}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Hora Encerr."}				, {'X3_TITSPA'	, "Hora Encerr."},;
				{'X3_TITENG'	, "Hora Encerr."}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, "99:99:99"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
   
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SK5'}				, {'X3_ORDEM'	,'12'},;
				{'X3_CAMPO'		, 'K5_DTATUA'}			, {'X3_TIPO'	,'D'},;
				{'X3_TAMANHO'	, 08}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Data Atualiz"}				, {'X3_TITSPA'	, "Data Atualiz"},;
				{'X3_TITENG'	, "Data Atualiz"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOALTERA}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
  	
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SK5'}				, {'X3_ORDEM'	,'13'},;
				{'X3_CAMPO'		, 'K5_HRATUA'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 08}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Hora Atualiz"}				, {'X3_TITSPA'	, "Hora Atualiz"},;
				{'X3_TITENG'	, "Hora Atualiz"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, "99:99:99"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})   

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SK5'}				, {'X3_ORDEM'	,'14'},;
				{'X3_CAMPO'		, 'K5_SEVERID'}			, {'X3_TIPO'	,'N'},;
				{'X3_TAMANHO'	, 03}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Nivel Sever."}				, {'X3_TITSPA'	, "Nivel Sever."},;
				{'X3_TITENG'	, "Nivel Sever."}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})  	

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SK5'}				, {'X3_ORDEM'	,'15'},;
				{'X3_CAMPO'		, 'K5_CODSLA'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Cod. SLA"}				, {'X3_TITSPA'	, "Cod. SLA"},;
				{'X3_TITENG'	, "Cod. SLA"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})  

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SK5'}				, {'X3_ORDEM'	,'16'},;
				{'X3_CAMPO'		, 'K5_CODRESP'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Cod. Respons."}				, {'X3_TITSPA'	, "Cod. Respons."},;
				{'X3_TITENG'	, "Cod. Respons."}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SK5'}				, {'X3_ORDEM'	,'17'},;
				{'X3_CAMPO'		, 'K5_CODANT'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Reg. Origem"}				, {'X3_TITSPA'	, "Reg. Origem"},;
				{'X3_TITENG'	, "Reg. Origem"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SK5'}				, {'X3_ORDEM'	,'18'},;
				{'X3_CAMPO'		, 'K5_STATUS'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 01}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Status"}				, {'X3_TITSPA'	, "Status"},;
				{'X3_TITENG'	, "Status"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, '0'},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, "0=Nao notificado;1=Notificado;2=Encerrado"},;
				{'X3_CBOXSPA'	, "0=Nao notificado;1=Notificado;2=Encerrado"}					, {'X3_CBOXENG'	, "0=Nao notificado;1=Notificado;2=Encerrado"},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})				

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SK5'}				, {'X3_ORDEM'	,'19'},;
				{'X3_CAMPO'		, 'K5_CODBLK'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 50}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Acao p/ SLA"}				, {'X3_TITSPA'	, "Acao p/ SLA"},;
				{'X3_TITENG'	, "Acao p/ SLA"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SK6'}				, {'X3_ORDEM'	,'01'},;
				{'X3_CAMPO'		, 'K6_FILIAL'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, FWGETTAMFILIAL}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Filial"}				, {'X3_TITSPA'	, "Filial"},;
				{'X3_TITENG'	, "Filial"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, ""},;
				{'X3_CONTEXT'	, ""}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})				

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SK6'}				, {'X3_ORDEM'	,'02'},;
				{'X3_CAMPO'		, 'K6_CODSLA'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Cod. do SLA"}				, {'X3_TITSPA'	, "Cod. do SLA"},;
				{'X3_TITENG'	, "Cod. do SLA"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, "999999"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, "IIF(INCLUI, GETSXENUM('SK6','K6_CODSLA'),'')"},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
	
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SK6'}				, {'X3_ORDEM'	,'03'},;
				{'X3_CAMPO'		, 'K6_NOME'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 30}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Nome do SLA"}				, {'X3_TITSPA'	, "Nome do SLA"},;
				{'X3_TITENG'	, "Nome do SLA"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SK6'}				, {'X3_ORDEM'	,'04'},;
				{'X3_CAMPO'		, 'K6_DESCRI'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 200}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Descr. SLA"}				, {'X3_TITSPA'	, "Descr. SLA"},;
				{'X3_TITENG'	, "Descr. SLA"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
	
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SK6'}				, {'X3_ORDEM'	,'05'},;
				{'X3_CAMPO'		, 'K6_PRIORID'}			, {'X3_TIPO'	,'N'},;
				{'X3_TAMANHO'	, 03}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Prioridade"}				, {'X3_TITSPA'	, "Prioridade"},;
				{'X3_TITENG'	, "Prioridade"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SK6'}				, {'X3_ORDEM'	,'06'},;
				{'X3_CAMPO'		, 'K6_CODRESP'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Cod. Respons."}				, {'X3_TITSPA'	, "Cod. Respons."},;
				{'X3_TITENG'	, "Cod. Respons."}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "SK8"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})	

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SK6'}				, {'X3_ORDEM'	,'07'},;
				{'X3_CAMPO'		, 'K6_MODWF'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Modelo de WF"}				, {'X3_TITSPA'	, "Modelo de WF"},;
				{'X3_TITENG'	, "Modelo de WF"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "SKY"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SK6'}				, {'X3_ORDEM'	,'08'},;
				{'X3_CAMPO'		, 'K6_INIVIG'}			, {'X3_TIPO'	,'D'},;
				{'X3_TAMANHO'	, 08}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Ini Vigencia"}				, {'X3_TITSPA'	, "Ini Vigencia"},;
				{'X3_TITENG'	, "Ini Vigencia"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, "IIF( !Empty(M->K6_FIMVIG), (M->K6_FIMVIG > M->K6_INIVIG), .T.)"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SK6'}				, {'X3_ORDEM'	,'09'},;
				{'X3_CAMPO'		, 'K6_FIMVIG'}			, {'X3_TIPO'	,'D'},;
				{'X3_TAMANHO'	, 08}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Fim Vigencia"}				, {'X3_TITSPA'	, "Fim Vigencia"},;
				{'X3_TITENG'	, "Fim Vigencia"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, "M->K6_FIMVIG > M->K6_INIVIG"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SK6'}				, {'X3_ORDEM'	,'10'},;
				{'X3_CAMPO'		, 'K6_STATUS'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 01}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Status"}				, {'X3_TITSPA'	, "Status"},;
				{'X3_TITENG'	, "Status"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, "Pertence('12')"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, "'1'"},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, "1=Ativo;2=Inativo"},;
				{'X3_CBOXSPA'	, "1=Ativo;2=Inativo"}					, {'X3_CBOXENG'	, "1=Ativo;2=Inativo"},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SK6'}				, {'X3_ORDEM'	,'11'},;
				{'X3_CAMPO'		, 'K6_DSUTEIS'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 01}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Dias Uteis"}				, {'X3_TITSPA'	, "Dias Uteis"},;
				{'X3_TITENG'	, "Dias Uteis"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, "Pertence('12 ')       "},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, "1=Sim;2=Nao"},;
				{'X3_CBOXSPA'	, "1=Sim;2=Nao"}					, {'X3_CBOXENG'	, "1=Sim;2=Nao"},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SK7'}				, {'X3_ORDEM'	,'01'},;
				{'X3_CAMPO'		, 'K7_FILIAL'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, FWGETTAMFILIAL}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Filial"}				, {'X3_TITSPA'	, "Filial"},;
				{'X3_TITENG'	, "Filial"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, ""},;
				{'X3_CONTEXT'	, ""}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
		
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SK7'}				, {'X3_ORDEM'	,'02'},;
				{'X3_CAMPO'		, 'K7_NOMEENT'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 03}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Nome Entidad"}				, {'X3_TITSPA'	, "Nome Entidad"},;
				{'X3_TITENG'	, "Nome Entidad"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "SKX"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, "S"}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})	

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SK7'}				, {'X3_ORDEM'	,'03'},;
				{'X3_CAMPO'		, 'K7_CODENT'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 25}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Cod Entidade"}				, {'X3_TITSPA'	, "Cod Entidade"},;
				{'X3_TITENG'	, "Cod Entidade"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}}) 

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SK7'}				, {'X3_ORDEM'	,'04'},;
				{'X3_CAMPO'		, 'K7_CODSLA'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Cod. SLA"}				, {'X3_TITSPA'	, "Cod. SLA"},;
				{'X3_TITENG'	, "Cod. SLA"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SK7'}				, {'X3_ORDEM'	,'05'},;
				{'X3_CAMPO'		, 'K7_PESO'}			, {'X3_TIPO'	,'N'},;
				{'X3_TAMANHO'	, 05}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Peso da Ent."}				, {'X3_TITSPA'	, "Peso da Ent."},;
				{'X3_TITENG'	, "Peso da Ent."}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, "@E 99999"}					, {'X3_VALID'	, 'Positivo()'},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SK8'}				, {'X3_ORDEM'	,'01'},;
				{'X3_CAMPO'		, 'K8_FILIAL'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, FWGETTAMFILIAL}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Filial"}				, {'X3_TITSPA'	, "Filial"},;
				{'X3_TITENG'	, "Filial"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, ""},;
				{'X3_CONTEXT'	, ""}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SK8'}				, {'X3_ORDEM'	,'02'},;
				{'X3_CAMPO'		, 'K8_CODRESP'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Cod Respons."}				, {'X3_TITSPA'	, "Cod Respons."},;
				{'X3_TITENG'	, "Cod Respons."}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, "999999"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, "IIF(INCLUI, GETSXENUM('SK8','K8_CODRESP'),'')"},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})				

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SK8'}				, {'X3_ORDEM'	,'03'},;
				{'X3_CAMPO'		, 'K8_NOME'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 50}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Nome Respons"}				, {'X3_TITSPA'	, "Nome Respons"},;
				{'X3_TITENG'	, "Nome Respons"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SK8'}				, {'X3_ORDEM'	,'04'},;
				{'X3_CAMPO'		, 'K8_EMAIL'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 50}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "E-mail Respons"}				, {'X3_TITSPA'	, "E-mail Respons"},;
				{'X3_TITENG'	, "E-mail Respons"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})				

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SK8'}				, {'X3_ORDEM'	,'05'},;
				{'X3_CAMPO'		, 'K8_CODUSU'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Cod. Usuario"}				, {'X3_TITSPA'	, "Cod. Usuario"},;
				{'X3_TITENG'	, "Cod. Usuario"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "USR"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})   
	
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SK8'}				, {'X3_ORDEM'	,'06'},;
				{'X3_CAMPO'		, 'K8_SUPERIO'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Superior"}				, {'X3_TITSPA'	, "Superior"},;
				{'X3_TITENG'	, "Superior"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "SK8"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SK9'}				, {'X3_ORDEM'	,'01'},;
				{'X3_CAMPO'		, 'K9_FILIAL'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, FWGETTAMFILIAL}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Filial"}				, {'X3_TITSPA'	, "Filial"},;
				{'X3_TITENG'	, "Filial"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, ""},;
				{'X3_CONTEXT'	, ""}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})   

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SK9'}				, {'X3_ORDEM'	,'02'},;
				{'X3_CAMPO'		, 'K9_SEVERID'}			, {'X3_TIPO'	,'N'},;
				{'X3_TAMANHO'	, 03}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Nivel Sever."}				, {'X3_TITSPA'	, "Nivel Sever."},;
				{'X3_TITENG'	, "Nivel Sever."}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, "@E 999"}					, {'X3_VALID'	, 'Positivo()'},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
																				
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SK9'}				, {'X3_ORDEM'	,'03'},;
				{'X3_CAMPO'		, 'K9_NOME'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 50}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Nome Severid"}				, {'X3_TITSPA'	, "Nome Severid"},;
				{'X3_TITENG'	, "Nome Severid"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
	
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SK9'}				, {'X3_ORDEM'	,'04'},;
				{'X3_CAMPO'		, 'K9_HREXPIR'}			, {'X3_TIPO'	,'N'},;
				{'X3_TAMANHO'	, 03}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Hrs p/ Expir"}				, {'X3_TITSPA'	, "Hrs p/ Expir"},;
				{'X3_TITENG'	, "Hrs p/ Expir"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, "@E 999"}					, {'X3_VALID'	, 'Positivo()'},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
	
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SK9'}				, {'X3_ORDEM'	,'05'},;
				{'X3_CAMPO'		, 'K9_HRPSEXP'}			, {'X3_TIPO'	,'N'},;
				{'X3_TAMANHO'	, 03}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Hrs p/ notif"}				, {'X3_TITSPA'	, "Hrs p/ notif"},;
				{'X3_TITENG'	, "Hrs p/ notif"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, "@E 999"}					, {'X3_VALID'	, 'Positivo()'},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SK9'}				, {'X3_ORDEM'	,'06'},;
				{'X3_CAMPO'		, 'K9_CODSLA'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Cod. SLA"}				, {'X3_TITSPA'	, "Cod. SLA"},;
				{'X3_TITENG'	, "Cod. SLA"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})				

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKX'}				, {'X3_ORDEM'	,'01'},;
				{'X3_CAMPO'		, 'KX_FILIAL'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, FWGETTAMFILIAL}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Filial"}				, {'X3_TITSPA'	, "Filial"},;
				{'X3_TITENG'	, "Filial"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, ""},;
				{'X3_CONTEXT'	, ""}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKX'}				, {'X3_ORDEM'	,'02'},;
				{'X3_CAMPO'		, 'KX_NOMEENT'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 03}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Nome Entidad"}				, {'X3_TITSPA'	, "Nome Entidad"},;
				{'X3_TITENG'	, "Nome Entidad"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKX'}				, {'X3_ORDEM'	,'03'},;
				{'X3_CAMPO'		, 'KX_PESO'}			, {'X3_TIPO'	,'N'},;
				{'X3_TAMANHO'	, 03}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Peso Entid."}				, {'X3_TITSPA'	, "Peso Entid."},;
				{'X3_TITENG'	, "Peso Entid."}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, "@E 999"}					, {'X3_VALID'	, 'Positivo()'},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})	

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SU9'}				, {'X3_ORDEM'	,'10'},;
				{'X3_CAMPO'		, 'U9_ACAOSLA'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 01}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Acao SLA"}				, {'X3_TITSPA'	, "Acao SLA"},;
				{'X3_TITENG'	, "Acao SLA"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, "0=Nenhuma;1=Iniciar;2=Finalizar;3=Atualizar"},;
				{'X3_CBOXSPA'	, "0=Nenhuma;1=Iniciar;2=Finalizar;3=Atualizar"}					, {'X3_CBOXENG'	, "0=Nenhuma;1=Iniciar;2=Finalizar;3=Atualizar"},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKQ'}				, {'X3_ORDEM'	,'01'},;
				{'X3_CAMPO'		, 'KQ_FILIAL'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, FWGETTAMFILIAL}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Filial"}				, {'X3_TITSPA'	, "Filial"},;
				{'X3_TITENG'	, "Filial"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, ""},;
				{'X3_CONTEXT'	, ""}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKQ'}				, {'X3_ORDEM'	,'02'},;
				{'X3_CAMPO'		, 'KQ_CODQID'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 02}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Etapa QNC"}				, {'X3_TITSPA'	, "Etapa QNC"},;
				{'X3_TITENG'	, "Etapa QNC"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, "Naovazio() .And. ExistCpo('QID',M-> KQ_CODQID)  .AND. FreeForUse('SKQ',M-> KQ_CODQID) .AND. ExistChav('SKQ')"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "QIK"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, "S"}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKQ'}				, {'X3_ORDEM'	,'03'},;
				{'X3_CAMPO'		, 'KQ_NMQID'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 30}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Desc. Etapa"}				, {'X3_TITSPA'	, "Desc. Etapa"},;
				{'X3_TITENG'	, "Desc. Etapa"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, "IF(!INCLUI,POSICIONE('QID', 1, xFilial('QID')+M->KQ_CODQID,'QID_DESCTP'),'')"},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "V"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, "POSICIONE('QID', 1, xFilial('QID')+SKQ->KQ_CODQID,'QID_DESCTP')"}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKQ'}				, {'X3_ORDEM'	,'04'},;
				{'X3_CAMPO'		, 'KQ_CODOCO'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 30}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Ocorrencia"}				, {'X3_TITSPA'	, "Ocorrencia"},;
				{'X3_TITENG'	, "Ocorrencia"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, "Naovazio() .And. ExistCpo('SU9',M-> KQ_CODOCO,2)"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "SU9"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})				

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKQ'}				, {'X3_ORDEM'	,'05'},;
				{'X3_CAMPO'		, 'KQ_NMOCO'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 30}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Desc. Ocorr"}				, {'X3_TITSPA'	, "Desc. Ocorr"},;
				{'X3_TITENG'	, "Desc. Ocorr"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, "IF(!INCLUI,POSICIONE('SU9', 2, xFilial('SU9')+M->KQ_CODOCO,'U9_DESC'),'')"},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "V"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, "POSICIONE('SU9', 2, xFilial('SU9')+SKQ->KQ_CODOCO,'U9_DESC')"}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKQ'}				, {'X3_ORDEM'	,'06'},;
				{'X3_CAMPO'		, 'KQ_CODSUQ'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Ação"}				, {'X3_TITSPA'	, "Ação"},;
				{'X3_TITENG'	, "Ação"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, "Naovazio() .And. ExistCpo('SUQ',M-> KQ_CODSUQ,1)  "},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "SUQ"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, "S"}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})	

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKQ'}				, {'X3_ORDEM'	,'07'},;
				{'X3_CAMPO'		, 'KQ_NMSUQ'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 30}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Desc. Ação"}				, {'X3_TITSPA'	, "Desc. Ação"},;
				{'X3_TITENG'	, "Desc. Ação"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, "IF(!INCLUI,POSICIONE('SUQ', 1, xFilial('SUQ')+M->KQ_CODSUQ,'UQ_DESC'),'')"},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "V"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, "POSICIONE('SUQ', 1, xFilial('SUQ')+SKQ->KQ_CODSUQ,'UQ_DESC')"}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})	

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKQ'}				, {'X3_ORDEM'	,'08'},;
				{'X3_CAMPO'		, 'KQ_ACAO'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 01}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Ação Especifica"}				, {'X3_TITSPA'	, "Ação Especifica"},;
				{'X3_TITENG'	, "Ação Especifica"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, "S"}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, "1=Finaliza Chamado;2=Retorna Pendencia"},;
				{'X3_CBOXSPA'	, "1=Finaliza Chamado;2=Retorna Pendencia"}					, {'X3_CBOXENG'	, "1=Finaliza Chamado;2=Retorna Pendencia"},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SUI'}				, {'X3_ORDEM'	,'01'},;
				{'X3_CAMPO'		, 'UI_FILIAL'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, FWGETTAMFILIAL}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Filial"}				, {'X3_TITSPA'	, "Filial"},;
				{'X3_TITENG'	, "Filial"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, ""},;
				{'X3_CONTEXT'	, ""}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SUI'}				, {'X3_ORDEM'	,'02'},;
				{'X3_CAMPO'		, 'UI_CODIGO'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Codigo"}				, {'X3_TITSPA'	, "Codigo"},;
				{'X3_TITENG'	, "Codigo"}				, {'X3_DESCRIC'	, "Codigo do Servico de SLA"},;
				{'X3_DESCSPA'	, "Codigo do Servico de SLA"}					, {'X3_DESCENG'	, "Codigo do Servico de SLA"},;
				{'X3_PICTURE'	, "999999"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, "IIF(INCLUI, GETSXENUM('SUI','UI_CODIGO'),'')"},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
				
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SUI'}				, {'X3_ORDEM'	,'03'},;
				{'X3_CAMPO'		, 'UI_NOME'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 60}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Nome"}				, {'X3_TITSPA'	, "Nome"},;
				{'X3_TITENG'	, "Nome"}				, {'X3_DESCRIC'	, "Nome do Servico de SLA"},;
				{'X3_DESCSPA'	, "Nome do Servico de SLA"}					, {'X3_DESCENG'	, "Nome do Servico de SLA"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SUI'}				, {'X3_ORDEM'	,'04'},;
				{'X3_CAMPO'		, 'UI_SEVERI'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 200}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Severidade"}				, {'X3_TITSPA'	, "Severidade"},;
				{'X3_TITENG'	, "Severidade"}				, {'X3_DESCRIC'	, "Severidade do Servico"},;
				{'X3_DESCSPA'	, "Severidade do Servico"}					, {'X3_DESCENG'	, "Severidade do Servico"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, 'A370VerFor()'},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})	

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SUI'}				, {'X3_ORDEM'	,'05'},;
				{'X3_CAMPO'		, 'UI_CONFIR'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 01}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Exibe Conf.?"}				, {'X3_TITSPA'	, "Exibe Conf.?"},;
				{'X3_TITENG'	, "Exibe Conf.?"}				, {'X3_DESCRIC'	, "Exibe Confirmacao da Sev"},;
				{'X3_DESCSPA'	, "Exibe Confirmacao da Sev"}					, {'X3_DESCENG'	, "Exibe Confirmacao da Sev"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, "Pertence('12 ')"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, "1=Sim;2=Nao"},;
				{'X3_CBOXSPA'	, "1=Sim;2=Nao"}					, {'X3_CBOXENG'	, "1=Sim;2=Nao"},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SUJ'}				, {'X3_ORDEM'	,'01'},;
				{'X3_CAMPO'		, 'UJ_FILIAL'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, FWGETTAMFILIAL}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Filial"}				, {'X3_TITSPA'	, "Filial"},;
				{'X3_TITENG'	, "Filial"}				, {'X3_DESCRIC'	, "Filial do Sistema"},;
				{'X3_DESCSPA'	, "Filial do Sistema"}					, {'X3_DESCENG'	, "Filial do Sistema"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, ""},;
				{'X3_CONTEXT'	, ""}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SUJ'}				, {'X3_ORDEM'	,'02'},;
				{'X3_CAMPO'		, 'UJ_ENTIDA'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 03}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Entidade"}				, {'X3_TITSPA'	, "Entidade"},;
				{'X3_TITENG'	, "Entidade"}				, {'X3_DESCRIC'	, "Entidade"},;
				{'X3_DESCSPA'	, "Entidade"}					, {'X3_DESCENG'	, "Entidade"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "SKX"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, "S"}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SUJ'}				, {'X3_ORDEM'	,'03'},;
				{'X3_CAMPO'		, 'UJ_DESCRI'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 50}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Descricao"}				, {'X3_TITSPA'	, "Descricao"},;
				{'X3_TITENG'	, "Descricao"}				, {'X3_DESCRIC'	, "Descricao da Entidade"},;
				{'X3_DESCSPA'	, "Descricao da Entidade"}					, {'X3_DESCENG'	, "Descricao da Entidade"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, "IIF(!INCLUI, POSICIONE('SX2',1,SUJ->UJ_ENTIDA,'X2NOME()'), '')"},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "V"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SUJ'}				, {'X3_ORDEM'	,'04'},;
				{'X3_CAMPO'		, 'UJ_VALOR'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 50}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Valor"}				, {'X3_TITSPA'	, "Valor"},;
				{'X3_TITENG'	, "Valor"}				, {'X3_DESCRIC'	, "Valor da Entidade"},;
				{'X3_DESCSPA'	, "Valor da Entidade"}					, {'X3_DESCENG'	, "Valor da Entidade"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, 'A370VerFor()'},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})  
	
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SUJ'}				, {'X3_ORDEM'	,'05'},;
				{'X3_CAMPO'		, 'UJ_CODIGO'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Codigo"}				, {'X3_TITSPA'	, "Codigo"},;
				{'X3_TITENG'	, "Codigo"}				, {'X3_DESCRIC'	, "Codigo do Servico de SLA"},;
				{'X3_DESCSPA'	, "Codigo do Servico de SLA"}					, {'X3_DESCENG'	, "Codigo do Servico de SLA"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,'21'},;
				{'X3_CAMPO'		, 'ADE_TIPO'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Comunicacao"}				, {'X3_TITSPA'	, "Comunicacao"},;
				{'X3_TITENG'	, "Comunicacao"}				, {'X3_DESCRIC'	, "Tipo de Comunicacao"},;
				{'X3_DESCSPA'	, "Tipo de Comunicacao"}					, {'X3_DESCENG'	, "Tipo de Comunicacao"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, "IIF(INCLUI .AND. !Empty(M->ADE_TIPO),ExistCpo('SUL',M->ADE_TIPO,1),.T.)"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "SUL"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, "S"}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})	

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,'22'},;
				{'X3_CAMPO'		, 'ADE_NMTIPO'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 30}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Descricao"}				, {'X3_TITSPA'	, "Descricao"},;
				{'X3_TITENG'	, "Descricao"}				, {'X3_DESCRIC'	, "Descricao da Comunicacao"},;
				{'X3_DESCSPA'	, "Descricao da Comunicacao"}					, {'X3_DESCENG'	, "Descricao da Comunicacao"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, "IIF(!INCLUI,POSICIONE('SUL',1,XFILIAL('SUL') + ADE->ADE_TIPO, 'UL_DESC'),'')"},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "V"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, "POSICIONE('SUL',1,XFILIAL('SUL') + ADE->ADE_TIPO, 'UL_DESC')"}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
	
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SUT'}				, {'X3_ORDEM'	,'01'},;
				{'X3_CAMPO'		, 'UT_FILIAL'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, FWGETTAMFILIAL}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Filial"}				, {'X3_TITSPA'	, "Filial"},;
				{'X3_TITENG'	, "Filial"}				, {'X3_DESCRIC'	, "Filial do Sistema"},;
				{'X3_DESCSPA'	, "Filial do Sistema"}					, {'X3_DESCENG'	, "Filial do Sistema"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, ""},;
				{'X3_CONTEXT'	, ""}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SUT'}				, {'X3_ORDEM'	,'02'},;
				{'X3_CAMPO'		, 'UT_CODIGO'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Codigo"}				, {'X3_TITSPA'	, "Codigo"},;
				{'X3_TITENG'	, "Codigo"}				, {'X3_DESCRIC'	, "Codigo do indicador"},;
				{'X3_DESCSPA'	, "Codigo do indicador"}					, {'X3_DESCENG'	, "Codigo do indicador"},;
				{'X3_PICTURE'	, "999999"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, "IIF(INCLUI, GETSXENUM('SUT','UT_CODIGO'),'')"},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SUT'}				, {'X3_ORDEM'	,'03'},;
				{'X3_CAMPO'		, 'UT_NOME'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 60}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Nome"}				, {'X3_TITSPA'	, "Nome"},;
				{'X3_TITENG'	, "Nome"}				, {'X3_DESCRIC'	, "Nome do Indicador"},;
				{'X3_DESCSPA'	, "Nome do Indicador"}					, {'X3_DESCENG'	, "Nome do Indicador"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
	
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SUT'}				, {'X3_ORDEM'	,'04'},;
				{'X3_CAMPO'		, 'UT_ATIVO'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 01}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Ativo?"}				, {'X3_TITSPA'	, "Ativo?"},;
				{'X3_TITENG'	, "Ativo?"}				, {'X3_DESCRIC'	, "Indicador esta ativo?"},;
				{'X3_DESCSPA'	, "Indicador esta ativo?"}					, {'X3_DESCENG'	, "Indicador esta ativo?"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, "Pertence('12 ')"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, "'1'"},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, "1=Sim;2=Nao"},;
				{'X3_CBOXSPA'	, "1=Sim;2=Nao"}					, {'X3_CBOXENG'	, "1=Sim;2=Nao"},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})           
	
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SUU'}				, {'X3_ORDEM'	,'01'},;
				{'X3_CAMPO'		, 'UU_AGBRES'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, FWGETTAMFILIAL}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Filial"}				, {'X3_TITSPA'	, "Filial"},;
				{'X3_TITENG'	, "Filial"}				, {'X3_DESCRIC'	, "Filial do Sistema"},;
				{'X3_DESCSPA'	, "Filial do Sistema"}					, {'X3_DESCENG'	, "Filial do Sistema"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 1},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, ""},;
				{'X3_CONTEXT'	, ""}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SUU'}				, {'X3_ORDEM'	,'02'},;
				{'X3_CAMPO'		, 'UU_CODSUT'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Cod. SUT"}				, {'X3_TITSPA'	, "Cod. SUT"},;
				{'X3_TITENG'	, "Cod. SUT"}				, {'X3_DESCRIC'	, "Codigo do indicador"},;
				{'X3_DESCSPA'	, "Codigo do indicador"}					, {'X3_DESCENG'	, "Codigo do indicador"},;
				{'X3_PICTURE'	, "999999"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SUU'}				, {'X3_ORDEM'	,'04'},;
				{'X3_CAMPO'		, 'UU_CODSU9'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Ocorrencia"}				, {'X3_TITSPA'	, "Ocorrencia"},;
				{'X3_TITENG'	, "Ocorrencia"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, "Vazio() .OR. ExistCpo('SU9',M->UU_CODSU9,2)"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "SU9"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, "S"}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})	

AAdd(aRetSX3, {{'X3_ARQUIVO'	, 'SUU'}				, {'X3_ORDEM'	,'05'},;
				{'X3_CAMPO'		, 'UU_NMSU9'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 20}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Descricao"}				, {'X3_TITSPA'	, "Descricao"},;
				{'X3_TITENG'	, "Descricao"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, "IF(!INCLUI,POSICIONE('SU9', 2, xFilial('SU9')+SUU->UU_CODSU9,'U9_DESC'),'')"},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "V"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, "POSICIONE('SU9', 2, xFilial('SU9')+SUU->UU_CODSU9,'U9_DESC')"}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}}) 
	
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SUU'}				, {'X3_ORDEM'	,'06'},;
				{'X3_CAMPO'		, 'UU_CODSUQ'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Acao"}				, {'X3_TITSPA'	, "Acao"},;
				{'X3_TITENG'	, "Acao"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, "Vazio() .OR. ExistCpo('SUQ',M->UU_CODSUQ,1)"},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, "SUQ"}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, "S"}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})		  	

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SUU'}				, {'X3_ORDEM'	,'07'},;
				{'X3_CAMPO'		, 'UU_NMSUQ'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 20}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Descricao"}				, {'X3_TITSPA'	, "Descricao"},;
				{'X3_TITENG'	, "Descricao"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, "IIF(!INCLUI,POSICIONE('SUQ', 1, xFilial('SUQ')+SUU->UU_CODSUQ,'UQ_DESC'),'')"},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "V"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, "POSICIONE('SUQ', 1, xFilial('SUQ')+SUU->UU_CODSUQ,'UQ_DESC')"}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})
	 		    
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,'52'},;
				{'X3_CAMPO'		, 'ADE_OPEUSO'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Analist em uso"}				, {'X3_TITSPA'	, "Analist em uso"},;
				{'X3_TITENG'	, "Analist em uso"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, "S"}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})	

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}				, {'X3_ORDEM'	,'53'},;
				{'X3_CAMPO'		, 'ADE_SECUSO'}			, {'X3_TIPO'	,'N'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Hora em uso"}				, {'X3_TITSPA'	, "Hora em uso"},;
				{'X3_TITENG'	, "Hora em uso"}				, {'X3_DESCRIC'	, ""},;
				{'X3_DESCSPA'	, ""}					, {'X3_DESCENG'	, ""},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, "S"}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "V"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})	

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SU7'}				, {'X3_ORDEM'	,'29'},;
				{'X3_CAMPO'		, 'U7_PENDCHA'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 01}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Assume Ch."}				, {'X3_TITSPA'	, "Assume Ch."},;
				{'X3_TITENG'	, "Assume Ch."}				, {'X3_DESCRIC'	, "Assumir pendência do chamado?"},;
				{'X3_DESCSPA'	, "Assumir pendência do chamado?"}					, {'X3_DESCENG'	, "Assumir pendência do chamado?"},;
				{'X3_PICTURE'	, ""}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, "S"},;
				{'X3_BROWSE'	, "N"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, "R"}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, "1=Sim;2=Não;3=Pergunte"},;
				{'X3_CBOXSPA'	, "1=Sim;2=Não;3=Pergunte"}					, {'X3_CBOXENG'	, "1=Sim;2=Não;3=Pergunte"},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, "2"}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})	
																													
dbSelectArea("SX3")
dbSetOrder(2)      
If dbSeek("U4_TELE") 
	AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SU4'}	, {'X3_CAMPO'		, 'U4_TELE'},;
				{'X3_VALID'		, 'Iif(FunName()="TMKA061",Pertence("125"),Pertence("3"))'},;
				{'X3_CBOX'		, "1=Telemarketing;2=Televendas;3=Telecobrança;4=Todos;5=Teleatendimento"},;
				{'X3_CBOXSPA'	, "1=Telemarketing;2=Televendas;3=Telecobrança;4=Todos;5=Teleatendimento"},;
				{'X3_CBOXENG'	, "1=Telemarketing;2=Televendas;3=Telecobrança;4=Todos;5=Teleatendimento"}})		
EndIf                

dbSelectArea("SX3")
dbSetOrder(2)      
If dbSeek("U4_TIPO") 
	AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SU4'}	, {'X3_CAMPO'		, 'U4_TIPO'},;
				{'X3_CBOX'		, "1=Marketing;2=Cobranca;3=Vendas;4-TeleAtendimento"},;
				{'X3_CBOXSPA'	, "1=Marketing;2=Cobranca;3=Vendas;4-TeleAtendimento"},;
				{'X3_CBOXENG'	, "1=Marketing;2=Cobranca;3=Vendas;4-TeleAtendimento"}})
EndIf
    
If dbSeek("U7_TIPOATE")                                              
	AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SU7'}	, {'X3_CAMPO'		, 'U7_TIPOATE'},;
				{'X3_VALID'		, 'Pertence("123456")'},;
				{'X3_CBOX'		, "1=TeleMarketing;2=TeleVendas;3=Telecobranca;4=Todos;5=Tmk e Tlv;6=TeleAtendimento"},;
				{'X3_CBOXSPA'	, "1=TeleMarketing;2=TeleVendas;3=Telecobranca;4=Todos;5=Tmk e Tlv;6=TeleAtendimento"},;
				{'X3_CBOXENG'	, "1=TeleMarketing;2=TeleVendas;3=Telecobranca;4=Todos;5=Tmk e Tlv;6=TeleAtendimento"}})
EndIf              

DbSelectArea("SXB")
DbSetOrder(1)
If DbSeek("FU7   601")
	RecLock("SXB", .F.)
	Replace XB_CONTEM  With '(SU7->U7_VALIDO == "1") .AND. ((SU7->U7_TIPOATE == M->U4_TELE) .OR. (SU7->U7_TIPOATE $ "45") .OR. ((SU7->U7_TIPOATE == "6") .AND. (M->U4_TELE == "5")))'	
	DbCommit()
	MsUnlock()
EndIf           

dbSelectArea("SX3")
dbSetOrder(2)      
If dbSeek("KQ_ACAO")
	AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKQ'}	, {'X3_CAMPO'		, 'KQ_ACAO'},;
				{'X3_CBOX'		, "1=Finaliza Chamado;2=Retorna Pendencia"},;
				{'X3_CBOXSPA'	, "1=Finaliza Chamado;2=Retorna Pendencia"},;
				{'X3_CBOXENG'	, "1=Finaliza Chamado;2=Retorna Pendencia"}})	
EndIf           
    
If dbSeek("ADE_CODIGO")
	AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}	, {'X3_CAMPO'		, 'ADE_CODIGO'},;
				{'X3_RELACAO'		, "TKNUMERO('ADE','ADE_CODIGO')"}})	
EndIf     
    
If dbSeek("U9_CODIGO")
	AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SU9'}	, {'X3_CAMPO'		, 'U9_CODIGO'},;
				{'X3_PICTURE'		, "!@"}})	
EndIf    
     
If dbSeek("ADE_MIDIA")
	AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}	, {'X3_CAMPO'		, 'U9_CODIGO'},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}})	
EndIf            
      
If dbSeek("ADE_NMMIDI") 
	AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}	, {'X3_CAMPO'		, 'ADE_NMMIDI'},;
				{'X3_USADO'		, X3_USADO_NAOUSADO}})	
EndIf            
 
If dbSeek("ADF_DATA")
	AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADF'}	, {'X3_CAMPO'		, 'ADF_DATA'},;
				{'X3_TIPO'		, "D"},;
				{'X3_RELACAO'	, "DDATABASE"}})	
EndIf            
    
If dbSeek("KQ_NMQID")
	AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKQ'}	, {'X3_CAMPO'		, 'KQ_NMQID'},;
				{'X3_RELACAO'	, "IF(!INCLUI,POSICIONE('QID', 1, xFilial('QID')+SKQ->KQ_CODQID,'QID_DESCTP'),'')"}})
EndIf                  
  
If dbSeek("KQ_NMOCO")
	AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKQ'}	, {'X3_CAMPO'		, 'KQ_NMOCO'},;
				{'X3_RELACAO'	, "IF(!INCLUI,POSICIONE('SU9', 2, xFilial('SU9')+SKQ->KQ_CODOCO,'U9_DESC'),'')"}})	
EndIf            
    
If dbSeek("KQ_NMSUQ")
	AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SKQ'}	, {'X3_CAMPO'		, 'KQ_NMSUQ'},;
				{'X3_RELACAO'	, "IF(!INCLUI,POSICIONE('SUQ', 1, xFilial('SUQ')+SKQ->KQ_CODSUQ,'UQ_DESC'),'')"}})	
EndIf            
   
If dbSeek("U9_CODIGO")
	AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SU9'}	, {'X3_CAMPO'		, 'U9_CODIGO'},;
				{'X3_PICTURE'		, "@x"},;
				{'X3_VALID'	, "Naovazio() .And. ExistChav('SU9',M->U9_ASSUNTO+M->U9_CODIGO, 1)"}})
EndIf            
   
If dbSeek("U9_ASSUNTO")
	AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADF'}	, {'X3_CAMPO'		, 'ADF_DATA'},;
				{'X3_PICTURE'		, "@x"},;
				{'X3_VALID'	, "Naovazio() .And. ExistChav('SU9',M->U9_ASSUNTO+M->U9_CODIGO, 1)"}})	
EndIf     
     
If dbSeek("ADE_CODSB1")
	AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}	, {'X3_CAMPO'		, 'ADE_CODSB1'},;
				{'X3_VALID'	, "ExistCpo('SB1')"}})
EndIf     
  
If dbSeek("ADE_CODCAM")	
	AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}	, {'X3_CAMPO'		, 'ADE_CODCAM'},;
					{'X3_TRIGGER'	, "S"}})
EndIf  
    
If dbSeek("U0_PENDCHA")
	AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SU0'}	, {'X3_CAMPO'		, 'U0_PENDCHA'},;
				{'X3_CBOX'		, "1=Analista;2=Equipe/Analista;3=Pergunte;4=Todos"},;
				{'X3_CBOXSPA'	, "1=Analista;2=Equipe/Analista;3=Pergunte;4=Todos"},;
				{'X3_CBOXENG'	, "1=Analista;2=Equipe/Analista;3=Pergunte;4=Todos"}})	
EndIf           
     
If dbSeek("ADE_CODORI")
	AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}	, {'X3_CAMPO'		, 'ADE_CODORI'},;
					{'X3_VALID'	, "FQNCNTAB('3',M->ADE_CODORI,.T.)"}})
EndIf  
    
If dbSeek("ADE_CODEFE")
	AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}	, {'X3_CAMPO'		, 'ADE_CODEFE'},;
				{'X3_RELACAO'	, "FQNCNTAB('2',M->ADE_CODEFE,.T.)"}})
EndIf  
  
If dbSeek("ADE_CODCAT")
	AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}	, {'X3_CAMPO'		, 'ADE_CODCAT'},;
					{'X3_VALID'	, "FQNCNTAB('4',M->ADE_CODCAT,.T.)"	}})	
EndIf                                                           
   
If dbSeek("ADE_CODCAU")
	AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ADE'}	, {'X3_CAMPO'		, 'ADE_CODCAU'},;
					{'X3_VALID'	, "FQNCNTAB('1',M->ADE_CODCAU,.T.)"}})
EndIf	


SX3->(dbSetOrder(1))
SX3->(dbSeek("ACH"))
While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "ACH" 
	cOrdem := SX3->X3_ORDEM     
	SX3->(dbSkip())
EndDo 
cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'ACH'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'ACH_CODTMK'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Cod Atend"}				, {'X3_TITSPA'	, "Cod Atend"},;
				{'X3_TITENG'	, "Cod Atend"}				, {'X3_DESCRIC'	, "Codigo do Atendimento"},;
				{'X3_DESCSPA'	, "Codigo do Atendimento"}					, {'X3_DESCENG'	, "Codigo do Atendimento"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, ""}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, ""}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

SX3->(dbSetOrder(1))
SX3->(dbSeek("SU5"))
While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SU5" 
	cOrdem := SX3->X3_ORDEM     
	SX3->(dbSkip())
EndDo 
cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'AD1'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'AD1_CODTMK'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 06}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Cod Atend"}				, {'X3_TITSPA'	, "Cod Atend"},;
				{'X3_TITENG'	, "Cod Atend"}				, {'X3_DESCRIC'	, "Codigo do Atendimento"},;
				{'X3_DESCSPA'	, "Codigo do Atendimento"}					, {'X3_DESCENG'	, "Codigo do Atendimento"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, ''},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, ""}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, ""}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, ""},;
				{'X3_CBOXSPA'	, ""}					, {'X3_CBOXENG'	, ""},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

SX3->(dbSetOrder(1))
SX3->(dbSeek("SUQ"))
While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SUQ" 
	cOrdem := SX3->X3_ORDEM     
	SX3->(dbSkip())
EndDo 
cOrdem	:= Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem	:= RetAsc(Str(cOrdem),2,.T.)

AAdd(aRetSX3, {	{'X3_ARQUIVO'	, 'SUQ'}				, {'X3_ORDEM'	,cOrdem},;
				{'X3_CAMPO'		, 'UQ_INTWOR'}			, {'X3_TIPO'	,'C'},;
				{'X3_TAMANHO'	, 01}					, {'X3_DECIMAL'	, 0},;
				{'X3_TITULO'	, "Grv. Atendim"}				, {'X3_TITSPA'	, "Grv. Atendim"},;
				{'X3_TITENG'	, "Grv. Atendim"}				, {'X3_DESCRIC'	, "Grava atendimento?"},;
				{'X3_DESCSPA'	, "Grava atendimento?"}					, {'X3_DESCENG'	, "Grava atendimento?"},;
				{'X3_PICTURE'	, "@!"}					, {'X3_VALID'	, ''},;
				{'X3_USADO'		, X3_USADO_EMUSO}		, {'X3_RELACAO'	, "'2'"},;
				{'X3_F3'		, ""}					, {'X3_NIVEL'	, 0},;
				{'X3_RESERV'	, "þA"}					, {'X3_CHECK'	, ""},;
				{'X3_TRIGGER'	, ""}					, {'X3_PROPRI'	, ""},;
				{'X3_BROWSE'	, "S"}					, {'X3_VISUAL'	, "A"},;
				{'X3_CONTEXT'	, ""}					, {'X3_OBRIGAT'	, ""},;
				{'X3_VLDUSER'	, ""}					, {'X3_CBOX'	, "1=Sim;2=Nao"},;
				{'X3_CBOXSPA'	, "1=Sim;2=Nao"}					, {'X3_CBOXENG'	, "1=Sim;2=Nao"},;
				{'X3_PICTVAR'	, ""}					, {'X3_WHEN'	, ""},;
				{'X3_INIBRW'	, ""}					, {'X3_GRPSXG'	, ""},;
				{'X3_FOLDER'	, ""}					, {'X3_PYME'	, "S"},;
				{'X3_IDXSRV'	, "N"}					, {'X3_ORTOGRA'	, "N"},;
				{'X3_IDXFLD'	, "N"}})

																							
Return(aRetSX3)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³   AtuSX2 ³Autor  ³ Vendas - CRM          ³Data  ³18/01/2009|±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de processamento da gravacao do SX2 - Arquivos       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Atualizacao SIGATMK                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AtuSX2()
Local aRetSX2  := {}
Local cPath    := Posicione('SX2',1,'SC5','X2_PATH')
Local cNomeArq := ''
Local aAreaSX2 := SX2->(GetArea())

cNomeArq := SubStr( Posicione('SX2',1,'SC5','X2_ARQUIVO'),4,5 )

AAdd(aRetSX2, {	{'X2_CHAVE'		, 'ADJ' },;
				{'X2_PATH'		, cPath },;
				{'X2_ARQUIVO'	, "ADJ"+cEmpAnt+"0" },;
				{'X2_NOME'		, 'Prod./Categ. da oportunidade' },;
				{'X2_NOMESPA'	, 'Prod./Categ. da oportunidade' },;
				{'X2_NOMEENG'	, 'Prod./Categ. da oportunidade' },;
				{'X2_DELET'		,0},;
				{'X2_MODO'		,'E'},;
				{'X2_TTS'		,""},;
				{'X2_ROTINA'	,""},;
				{'X2_UNICO'		,"ADJ_FILIAL+ADJ_NROPOR+ADJ_REVISA+ADJ_PROPOS+ADJ_NUMORC+ADJ_ITEM+ADJ_PROD"},;
				{'X2_PYME'	,"S"} }) 

AAdd(aRetSX2, {	{'X2_CHAVE'		, 'AG8' },;
				{'X2_PATH'		, '' },;
				{'X2_ARQUIVO'	, "AG8"+cEmpAnt+"0" },;
				{'X2_NOME'		, 'Assunto x Infs Chamado' },;
				{'X2_NOMESPA'	, 'Assunto x Infs Chamado' },;
				{'X2_NOMEENG'	, 'Assunto x Infs Chamado' },;
				{'X2_DELET'		,0},;
				{'X2_MODO'		,'C'},;
				{'X2_TTS'		,""},;
				{'X2_ROTINA'	,""},;
				{'X2_UNICO'		,"AG8_FILIAL+AG8_ASSUNT+AG8_TIPO+AG8_COD"},;
				{'X2_PYME'	,"S"} }) 	

AAdd(aRetSX2, {	{'X2_CHAVE'		, 'AG9' },;
				{'X2_PATH'		, '' },;
				{'X2_ARQUIVO'	, "AG9"+cEmpAnt+"0" },;
				{'X2_NOME'		, 'OPERADORES X GRUPOS' },;
				{'X2_NOMESPA'	, 'OPERADORES X GRUPOS' },;
				{'X2_NOMEENG'	, 'OPERADORES X GRUPOS' },;
				{'X2_DELET'		,0},;
				{'X2_MODO'		,'C'},;
				{'X2_TTS'		,""},;
				{'X2_ROTINA'	,""},;
				{'X2_UNICO'		,"AG9_FILIAL+AG9_CODSU7+AG9_CODSU0"},;
				{'X2_PYME'	,"S"} }) 

AAdd(aRetSX2, {	{'X2_CHAVE'		, 'AGA' },;
				{'X2_PATH'		, '' },;
				{'X2_ARQUIVO'	, "AGA"+cEmpAnt+"0" },;
				{'X2_NOME'		, 'ENDERECOS X ENTIDADES' },;
				{'X2_NOMESPA'	, 'ENDERECOS X ENTIDADES' },;
				{'X2_NOMEENG'	, 'ENDERECOS X ENTIDADES' },;
				{'X2_DELET'		,0},;
				{'X2_MODO'		,'C'},;
				{'X2_TTS'		,""},;
				{'X2_ROTINA'	,""},;
				{'X2_UNICO'		,""},;
				{'X2_PYME'	,"S"} })				

AAdd(aRetSX2, {	{'X2_CHAVE'		, 'AGB' },;
				{'X2_PATH'		, '' },;
				{'X2_ARQUIVO'	, "AGB"+cEmpAnt+"0" },;
				{'X2_NOME'		, 'TELEFONES X ENTIDADES' },;
				{'X2_NOMESPA'	, 'TELEFONES X ENTIDADES' },;
				{'X2_NOMEENG'	, 'TELEFONES X ENTIDADES' },;
				{'X2_DELET'		,0},;
				{'X2_MODO'		,'C'},;
				{'X2_TTS'		,""},;
				{'X2_ROTINA'	,""},;
				{'X2_UNICO'		,""},;
				{'X2_PYME'	,"S"} })			

AAdd(aRetSX2, {	{'X2_CHAVE'		, 'AGC' },;
				{'X2_PATH'		, '' },;
				{'X2_ARQUIVO'	, "AGC"+cEmpAnt+"0" },;
				{'X2_NOME'		, 'Regras monitor. Service Desk' },;
				{'X2_NOMESPA'	, 'Regras monitor. Service Desk' },;
				{'X2_NOMEENG'	, 'Regras monitor. Service Desk' },;
				{'X2_DELET'		,0},;
				{'X2_MODO'		,'C'},;
				{'X2_TTS'		,""},;
				{'X2_ROTINA'	,""},;
				{'X2_UNICO'		,"AGC_FILIAL+AGC_COD"},;
				{'X2_PYME'	,"S"} })

AAdd(aRetSX2, {	{'X2_CHAVE'		, 'AGD' },;
				{'X2_PATH'		, '' },;
				{'X2_ARQUIVO'	, "AGD"+cEmpAnt+"0" },;
				{'X2_NOME'		, 'Item monitoracao Service Desk' },;
				{'X2_NOMESPA'	, 'Item monitoracao Service Desk' },;
				{'X2_NOMEENG'	, 'Item monitoracao Service Desk' },;
				{'X2_DELET'		,0},;
				{'X2_MODO'		,'C'},;
				{'X2_TTS'		,""},;
				{'X2_ROTINA'	,""},;
				{'X2_UNICO'		,"AGD_FILIAL+AGD_COD+AGD_TIPO+AGD_ITEM"},;
				{'X2_PYME'	,"S"} })	

AAdd(aRetSX2, {	{'X2_CHAVE'		, 'ADK' },;
				{'X2_PATH'		, '' },;
				{'X2_ARQUIVO'	, "ADK"+cEmpAnt+"0" },;
				{'X2_NOME'		, 'Cad. de Unidade de negocios' },;
				{'X2_NOMESPA'	, 'Cad. de Unidade de negocios' },;
				{'X2_NOMEENG'	, 'Cad. de Unidade de negocios' },;
				{'X2_DELET'		,0},;
				{'X2_MODO'		,'E'},;
				{'X2_TTS'		,""},;
				{'X2_ROTINA'	,""},;
				{'X2_UNICO'		,"ADK_FILIAL+ADK_COD"},;
				{'X2_PYME'	,"S"} })				

AAdd(aRetSX2, {	{'X2_CHAVE'		, 'ADL' },;
				{'X2_PATH'		, '' },;
				{'X2_ARQUIVO'	, "ADL"+cEmpAnt+"0" },;
				{'X2_NOME'		, 'Controle de Conta do Vendedor' },;
				{'X2_NOMESPA'	, 'Controle de Conta do Vendedor' },;
				{'X2_NOMEENG'	, 'Controle de Conta do Vendedor' },;
				{'X2_DELET'		,0},;
				{'X2_MODO'		,'C'},;
				{'X2_TTS'		,""},;
				{'X2_ROTINA'	,""},;
				{'X2_UNICO'		,""},;
				{'X2_PYME'	,"S"} })	


AAdd(aRetSX2, {	{'X2_CHAVE'		, 'SKA' },;
				{'X2_PATH'		, '' },;
				{'X2_ARQUIVO'	, "SKA"+cEmpAnt+"0" },;
				{'X2_NOME'		, 'Modelos de Atendimento' },;
				{'X2_NOMESPA'	, 'Modelos de Atendimento' },;
				{'X2_NOMEENG'	, 'Modelos de Atendimento' },;
				{'X2_DELET'		,0},;
				{'X2_MODO'		,'C'},;
				{'X2_TTS'		,""},;
				{'X2_ROTINA'	,""},;
				{'X2_UNICO'		,""},;
				{'X2_PYME'	,"S"} })

AAdd(aRetSX2, {	{'X2_CHAVE'		, 'SKB' },;
				{'X2_PATH'		, '' },;
				{'X2_ARQUIVO'	, "SKB"+cEmpAnt+"0" },;
				{'X2_NOME'		, 'Tabelas associadas' },;
				{'X2_NOMESPA'	, 'Tabelas associadas' },;
				{'X2_NOMEENG'	, 'Tabelas associadas' },;
				{'X2_DELET'		,0},;
				{'X2_MODO'		,'C'},;
				{'X2_TTS'		,""},;
				{'X2_ROTINA'	,""},;
				{'X2_UNICO'		,""},;
				{'X2_PYME'	,"S"} })				

AAdd(aRetSX2, {	{'X2_CHAVE'		, 'SKJ' },;
				{'X2_PATH'		, '' },;
				{'X2_ARQUIVO'	, "SKJ"+cEmpAnt+"0" },;
				{'X2_NOME'		, 'Botoes do teleatendimento' },;
				{'X2_NOMESPA'	, 'Botoes do teleatendimento' },;
				{'X2_NOMEENG'	, 'Botoes do teleatendimento' },;
				{'X2_DELET'		,0},;
				{'X2_MODO'		,'C'},;
				{'X2_TTS'		,""},;
				{'X2_ROTINA'	,""},;
				{'X2_UNICO'		,""},;
				{'X2_PYME'	,"S"} })

AAdd(aRetSX2, {	{'X2_CHAVE'		, 'SKW' },;
				{'X2_PATH'		, '' },;
				{'X2_ARQUIVO'	, "SKW"+cEmpAnt+"0" },;
				{'X2_NOME'		, 'Registros de Workflow (SSIM)' },;
				{'X2_NOMESPA'	, 'Registros de Workflow (SSIM)' },;
				{'X2_NOMEENG'	, 'Registros de Workflow (SSIM)' },;
				{'X2_DELET'		,0},;
				{'X2_MODO'		,'E'},;
				{'X2_TTS'		,""},;
				{'X2_ROTINA'	,""},;
				{'X2_UNICO'		,""},;
				{'X2_PYME'	,"S"} })

AAdd(aRetSX2, {	{'X2_CHAVE'		, 'SKY' },;
				{'X2_PATH'		, '' },;
				{'X2_ARQUIVO'	, "SKY"+cEmpAnt+"0" },;
				{'X2_NOME'		, 'Modelo de Workflow' },;
				{'X2_NOMESPA'	, 'Modelo de Workflow' },;
				{'X2_NOMEENG'	, 'Modelo de Workflow' },;
				{'X2_DELET'		,0},;
				{'X2_MODO'		,'E'},;
				{'X2_TTS'		,""},;
				{'X2_ROTINA'	,""},;
				{'X2_UNICO'		,""},;
				{'X2_PYME'	,"S"} })
	
AAdd(aRetSX2, {	{'X2_CHAVE'		, 'ADW' },;
				{'X2_PATH'		, '' },;
				{'X2_ARQUIVO'	, "ADW"+cEmpAnt+"0" },;
				{'X2_NOME'		, 'Processos CRM x Ação' },;
				{'X2_NOMESPA'	, 'Processos CRM x Ação' },;
				{'X2_NOMEENG'	, 'Processos CRM x Ação' },;
				{'X2_DELET'		,0},;
				{'X2_MODO'		,'E'},;
				{'X2_TTS'		,""},;
				{'X2_ROTINA'	,""},;
				{'X2_UNICO'		,""},;
				{'X2_PYME'	,"S"} })

AAdd(aRetSX2, {	{'X2_CHAVE'		, 'ADE' },;
				{'X2_PATH'		, '' },;
				{'X2_ARQUIVO'	, "ADE"+cEmpAnt+"0" },;
				{'X2_NOME'		, 'Chamados de Help Desk' },;
				{'X2_NOMESPA'	, 'Chamados de Help Desk' },;
				{'X2_NOMEENG'	, 'Chamados de Help Desk' },;
				{'X2_DELET'		,0},;
				{'X2_MODO'		,'E'},;
				{'X2_TTS'		,""},;
				{'X2_ROTINA'	,""},;
				{'X2_UNICO'		,"ADE_FILIAL+ADE_CODIGO"},;
				{'X2_PYME'	,"S"} })
	
AAdd(aRetSX2, {	{'X2_CHAVE'		, 'ADF' },;
				{'X2_PATH'		, '' },;
				{'X2_ARQUIVO'	, "ADF"+cEmpAnt+"0" },;
				{'X2_NOME'		, 'Itens do chamado' },;
				{'X2_NOMESPA'	, 'Itens do chamado' },;
				{'X2_NOMEENG'	, 'Itens do chamado' },;
				{'X2_DELET'		,0},;
				{'X2_MODO'		,'E'},;
				{'X2_TTS'		,""},;
				{'X2_ROTINA'	,""},;
				{'X2_UNICO'		,""},;
				{'X2_PYME'	,"S"} })

AAdd(aRetSX2, {	{'X2_CHAVE'		, 'SKK' },;
				{'X2_PATH'		, '' },;
				{'X2_ARQUIVO'	, "SKK"+cEmpAnt+"0" },;
				{'X2_NOME'		, 'Assuntos por Equipe' },;
				{'X2_NOMESPA'	, 'Assuntos por Equipe' },;
				{'X2_NOMEENG'	, 'Assuntos por Equipe' },;
				{'X2_DELET'		,0},;
				{'X2_MODO'		,'E'},;
				{'X2_TTS'		,""},;
				{'X2_ROTINA'	,""},;
				{'X2_UNICO'		,""},;
				{'X2_PYME'	,"S"} })				
	
AAdd(aRetSX2, {	{'X2_CHAVE'		, 'SK5' },;
				{'X2_PATH'		, '' },;
				{'X2_ARQUIVO'	, "SK5"+cEmpAnt+"0" },;
				{'X2_NOME'		, 'Registros de SLA correntes' },;
				{'X2_NOMESPA'	, 'Registros de SLA correntes' },;
				{'X2_NOMEENG'	, 'Registros de SLA correntes' },;
				{'X2_DELET'		,0},;
				{'X2_MODO'		,'E'},;
				{'X2_TTS'		,""},;
				{'X2_ROTINA'	,""},;
				{'X2_UNICO'		,""},;
				{'X2_PYME'	,"S"} })
	
AAdd(aRetSX2, {	{'X2_CHAVE'		, 'SK6' },;
				{'X2_PATH'		, '' },;
				{'X2_ARQUIVO'	, "SK6"+cEmpAnt+"0" },;
				{'X2_NOME'		, 'Contrato de SLA' },;
				{'X2_NOMESPA'	, 'Contrato de SLA' },;
				{'X2_NOMEENG'	, 'Contrato de SLA' },;
				{'X2_DELET'		,0},;
				{'X2_MODO'		,'E'},;
				{'X2_TTS'		,""},;
				{'X2_ROTINA'	,""},;
				{'X2_UNICO'		,""},;
				{'X2_PYME'	,"S"} })
	
AAdd(aRetSX2, {	{'X2_CHAVE'		, 'SK7' },;
				{'X2_PATH'		, '' },;
				{'X2_ARQUIVO'	, "SK7"+cEmpAnt+"0" },;
				{'X2_NOME'		, 'Entidades associadas ao SLA' },;
				{'X2_NOMESPA'	, 'Entidades associadas ao SLA' },;
				{'X2_NOMEENG'	, 'Entidades associadas ao SLA' },;
				{'X2_DELET'		,0},;
				{'X2_MODO'		,'E'},;
				{'X2_TTS'		,""},;
				{'X2_ROTINA'	,""},;
				{'X2_UNICO'		,""},;
				{'X2_PYME'	,"S"} })

AAdd(aRetSX2, {	{'X2_CHAVE'		, 'SK8' },;
				{'X2_PATH'		, '' },;
				{'X2_ARQUIVO'	, "SK8"+cEmpAnt+"0" },;
				{'X2_NOME'		, 'Responsaveis pelo SLA' },;
				{'X2_NOMESPA'	, 'Responsaveis pelo SLA' },;
				{'X2_NOMEENG'	, 'Responsaveis pelo SLA' },;
				{'X2_DELET'		,0},;
				{'X2_MODO'		,'E'},;
				{'X2_TTS'		,""},;
				{'X2_ROTINA'	,""},;
				{'X2_UNICO'		,""},;
				{'X2_PYME'	,"S"} })

AAdd(aRetSX2, {	{'X2_CHAVE'		, 'SK9' },;
				{'X2_PATH'		, '' },;
				{'X2_ARQUIVO'	, "SK9"+cEmpAnt+"0" },;
				{'X2_NOME'		, 'Prazo de SLA por severidade' },;
				{'X2_NOMESPA'	, 'Prazo de SLA por severidade' },;
				{'X2_NOMEENG'	, 'Prazo de SLA por severidade' },;
				{'X2_DELET'		,0},;
				{'X2_MODO'		,'E'},;
				{'X2_TTS'		,""},;
				{'X2_ROTINA'	,""},;
				{'X2_UNICO'		,""},;
				{'X2_PYME'	,"S"} })

AAdd(aRetSX2, {	{'X2_CHAVE'		, 'SKX' },;
				{'X2_PATH'		, '' },;
				{'X2_ARQUIVO'	, "SKX"+cEmpAnt+"0" },;
				{'X2_NOME'		, 'Entidades habilitadas para SLA' },;
				{'X2_NOMESPA'	, 'Entidades habilitadas para SLA' },;
				{'X2_NOMEENG'	, 'Entidades habilitadas para SLA' },;
				{'X2_DELET'		,0},;
				{'X2_MODO'		,'E'},;
				{'X2_TTS'		,""},;
				{'X2_ROTINA'	,""},;
				{'X2_UNICO'		,""},;
				{'X2_PYME'	,"S"} })

AAdd(aRetSX2, {	{'X2_CHAVE'		, 'SKQ' },;
				{'X2_PATH'		, '' },;
				{'X2_ARQUIVO'	, "SKQ"+cEmpAnt+"0" },;
				{'X2_NOME'		, 'Etapas QNC x Ocorrencias' },;
				{'X2_NOMESPA'	, 'Etapas QNC x Ocorrencias' },;
				{'X2_NOMEENG'	, 'Etapas QNC x Ocorrencias' },;
				{'X2_DELET'		,0},;
				{'X2_MODO'		,'E'},;
				{'X2_TTS'		,""},;
				{'X2_ROTINA'	,""},;
				{'X2_UNICO'		,""},;
				{'X2_PYME'	,"S"} })
	
AAdd(aRetSX2, {	{'X2_CHAVE'		, 'SUI' },;
				{'X2_PATH'		, '' },;
				{'X2_ARQUIVO'	, "SUI"+cEmpAnt+"0" },;
				{'X2_NOME'		, 'Cabecalho Servico SLA' },;
				{'X2_NOMESPA'	, 'Cabecalho Servico SLA' },;
				{'X2_NOMEENG'	, 'Cabecalho Servico SLA' },;
				{'X2_DELET'		,0},;
				{'X2_MODO'		,'E'},;
				{'X2_TTS'		,""},;
				{'X2_ROTINA'	,""},;
				{'X2_UNICO'		,""},;
				{'X2_PYME'	,"S"} })

AAdd(aRetSX2, {	{'X2_CHAVE'		, 'SUJ' },;
				{'X2_PATH'		, '' },;
				{'X2_ARQUIVO'	, "SUJ"+cEmpAnt+"0" },;
				{'X2_NOME'		, 'Itens do Servico SLA' },;
				{'X2_NOMESPA'	, 'Itens do Servico SLA' },;
				{'X2_NOMEENG'	, 'Itens do Servico SLA' },;
				{'X2_DELET'		,0},;
				{'X2_MODO'		,'E'},;
				{'X2_TTS'		,""},;
				{'X2_ROTINA'	,""},;
				{'X2_UNICO'		,""},;
				{'X2_PYME'	,"S"} })
	
AAdd(aRetSX2, {	{'X2_CHAVE'		, 'SUT' },;
				{'X2_PATH'		, '' },;
				{'X2_ARQUIVO'	, "SUT"+cEmpAnt+"0" },;
				{'X2_NOME'		, 'Indicadores Gerenciais' },;
				{'X2_NOMESPA'	, 'Indicadores Gerenciais' },;
				{'X2_NOMEENG'	, 'Indicadores Gerenciais' },;
				{'X2_DELET'		,0},;
				{'X2_MODO'		,'E'},;
				{'X2_TTS'		,""},;
				{'X2_ROTINA'	,""},;
				{'X2_UNICO'		,""},;
				{'X2_PYME'	,"S"} })

AAdd(aRetSX2, {	{'X2_CHAVE'		, 'SUU' },;
				{'X2_PATH'		, '' },;
				{'X2_ARQUIVO'	, "SUU"+cEmpAnt+"0" },;
				{'X2_NOME'		, 'Indicador x Oco x Acao' },;
				{'X2_NOMESPA'	, 'Indicador x Oco x Acao' },;
				{'X2_NOMEENG'	, 'Indicador x Oco x Acao' },;
				{'X2_DELET'		,0},;
				{'X2_MODO'		,'E'},;
				{'X2_TTS'		,""},;
				{'X2_ROTINA'	,""},;
				{'X2_UNICO'		,""},;
				{'X2_PYME'	,"S"} })  
				
								
RestArea(aAreaSX2)	
Return(aRetSX2)


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³   AtuSIX ³ Autor ³ Vendas - CRM          ³Data  ³18/01/2009|±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de processamento da gravacao do SIX - Indices        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Atualizacao SIGATMK                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AtuSIX()
Local aRetSIX := {}

DbSelectArea("SIX")
DbSetOrder(1)
If !SIX->(DbSeek("ADJ1"))
AAdd(aRetSIX, {	{'INDICE'		, 'ADJ'},;
				{'ORDEM'		, '1'},;
				{'CHAVE'		, 'ADJ_FILIAL+ADJ_NROPOR+ADJ_REVISA+ADJ_PROD'},;
				{'DESCRICAO'	, 'Oportunidade+Revisao+Produto'},;
				{'DESCSPA'		, 'Oportunidade+Revisao+Produto'},;
				{'DESCENG'		, 'Oportunidade+Revisao+Produto'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})
EndIf

If !SIX->(DbSeek("ADJ2"))
AAdd(aRetSIX, {	{'INDICE'		, 'ADJ'},;
				{'ORDEM'		, '2'},;
				{'CHAVE'		, 'ADJ_FILIAL+ADJ_NROPOR+ADJ_REVISA+ADJ_CATEG+ADJ_PROD'},;
				{'DESCRICAO'	, 'Oportunidade+Revisao+Categoria+Produto'},;
				{'DESCSPA'		, 'Oportunidade+Revisao+Categoria+Produto'},;
				{'DESCENG'		, 'Oportunidade+Revisao+Categoria+Produto'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})
EndIf  

If !SIX->(DbSeek("ADJ3"))
AAdd(aRetSIX, {	{'INDICE'		, 'ADJ'},;
				{'ORDEM'		, '3'},;
				{'CHAVE'		, 'ADJ_FILIAL+ADJ_NROPOR+ADJ_REVISA+ADJ_PROPOS+ADJ_NUMORC+ADJ_ITEM'},;
				{'DESCRICAO'	, 'Oportunidade+Revisao+Proposta+Orcamento+Item'},;
				{'DESCSPA'		, 'Oportunidade+Revisao+Proposta+Orcamento+Item'},;
				{'DESCENG'		, 'Oportunidade+Revisao+Proposta+Orcamento+Item'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})
EndIf

If !SIX->(DbSeek("ACV5"))
AAdd(aRetSIX, {	{'INDICE'		, 'ACV'},;
				{'ORDEM'		, '5'},;
				{'CHAVE'		, 'ACV_FILIAL+ACV_CODPRO+ACV_CATEGO'},;
				{'DESCRICAO'	, 'Produto+Categoria'},;
				{'DESCSPA'		, 'Produto+Categoria'},;
				{'DESCENG'		, 'Produto+Categoria'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})
EndIf

If !SIX->(DbSeek("SCJ4"))
AAdd(aRetSIX, {	{'INDICE'		, 'SCJ'},;
				{'ORDEM'		, '4'},;
				{'CHAVE'		, 'CJ_FILIAL+CJ_PROPOST'},;
				{'DESCRICAO'	, 'Proposta No.'},;
				{'DESCSPA'		, 'Proposta No.'},;
				{'DESCENG'		, 'Proposta No.'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})
EndIf

If !SIX->(DbSeek("SCJ5"))
AAdd(aRetSIX, {	{'INDICE'		, 'SCJ'},;
				{'ORDEM'		, '5'},;
				{'CHAVE'		, 'CJ_FILIAL+CJ_NROPOR+CJ_REVISA'},;
				{'DESCRICAO'	, 'Oportunidade+Revisao Op.'},;
				{'DESCSPA'		, 'Oportunidade+Revisao Op.'},;
				{'DESCENG'		, 'Oportunidade+Revisao Op.'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})
EndIf

If !SIX->(DbSeek("SCK5"))
AAdd(aRetSIX, {	{'INDICE'		, 'SCK'},;
				{'ORDEM'		, '5'},;
				{'CHAVE'		, 'CK_FILIAL+CK_PROPOST+CK_ITEMPRO'},;
				{'DESCRICAO'	, 'Proposta No.'},;
				{'DESCSPA'		, 'Proposta No.'},;
				{'DESCENG'		, 'Proposta No.'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})
EndIf

If !SIX->(DbSeek("ADEL"))
AAdd(aRetSIX, {	{'INDICE'		, 'ADE'},;
				{'ORDEM'		, 'L'},;
				{'CHAVE'		, 'ADE_FILIAL+ADE_CHORIG'},;
				{'DESCRICAO'	, 'Ch Original'},;
				{'DESCSPA'		, 'Ch Original'},;
				{'DESCENG'		, 'Ch Original'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})
EndIf

If !SIX->(DbSeek("SU03"))
AAdd(aRetSIX, {	{'INDICE'		, 'SU0'},;
				{'ORDEM'		, '3'},;
				{'CHAVE'		, 'U0_FILIAL+U0_GRPSUP'},;
				{'DESCRICAO'	, 'Gp Superior'},;
				{'DESCSPA'		, 'Gp Superior'},;
				{'DESCENG'		, 'Gp Superior'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})
EndIf

If !SIX->(DbSeek("AG81"))
AAdd(aRetSIX, {	{'INDICE'		, 'AG8'},;
				{'ORDEM'		, '1'},;
				{'CHAVE'		, 'AG8_FILIAL+AG8_ASSUNT+AG8_TIPO+AG8_COD'},;
				{'DESCRICAO'	, 'Assunto+Tipo+Codigo'},;
				{'DESCSPA'		, 'Assunto+Tipo+Codigo'},;
				{'DESCENG'		, 'Assunto+Tipo+Codigo'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})
EndIf

If !SIX->(DbSeek("AG91"))
AAdd(aRetSIX, {	{'INDICE'		, 'AG9'},;
				{'ORDEM'		, '1'},;
				{'CHAVE'		, 'AG9_FILIAL+AG9_CODSU7+AG9_CODSU0'},;
				{'DESCRICAO'	, 'Operador+Grupo'},;
				{'DESCSPA'		, 'Operador+Grupo'},;
				{'DESCENG'		, 'Operador+Grupo'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})
EndIf



If !SIX->(DbSeek("AGA1"))
AAdd(aRetSIX, {	{'INDICE'		, 'AGA'},;
				{'ORDEM'		, '1'},;
				{'CHAVE'		, 'AGA_FILIAL+AGA_ENTIDA+AGA_CODENT+AGA_TIPO'},;
				{'DESCRICAO'	, 'Código+Código entidade+Tipo'},;
				{'DESCSPA'		, 'Código+Código entidade+Tipo'},;
				{'DESCENG'		, 'Código+Código entidade+Tipo'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})
EndIf

If !SIX->(DbSeek("AGA2"))
AAdd(aRetSIX, {	{'INDICE'		, 'AGA'},;
				{'ORDEM'		, '2'},;
				{'CHAVE'		, 'AGA_FILIAL+AGA_CODIGO'},;
				{'DESCRICAO'	, 'Código'},;
				{'DESCSPA'		, 'Código'},;
				{'DESCENG'		, 'Código'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})
EndIf			
						
If !SIX->(DbSeek("AGB1"))
AAdd(aRetSIX, {	{'INDICE'		, 'AGB'},;
				{'ORDEM'		, '1'},;
				{'CHAVE'		, 'AGB_FILIAL+AGB_ENTIDA+AGB_CODENT+AGB_TIPO'},;
				{'DESCRICAO'	, 'Entidade+Código entidade+Tipo'},;
				{'DESCSPA'		, 'Entidade+Código entidade+Tipo'},;
				{'DESCENG'		, 'Entidade+Código entidade+Tipo'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})
EndIf			

If !SIX->(DbSeek("AGB2"))
AAdd(aRetSIX, {	{'INDICE'		, 'AGB'},;
				{'ORDEM'		, '2'},;
				{'CHAVE'		, 'AGB_FILIAL+AGB_CODIGO'},;
				{'DESCRICAO'	, 'Código'},;
				{'DESCSPA'		, 'Código'},;
				{'DESCENG'		, 'Código'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})
EndIf

AAdd(aRetSIX, {	{'INDICE'		, 'AGC'},;
				{'ORDEM'		, '1'},;
				{'CHAVE'		, 'AGC_FILIAL+AGC_COD'},;
				{'DESCRICAO'	, 'Codigo'},;
				{'DESCSPA'		, 'Codigo'},;
				{'DESCENG'		, 'Codigo'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})

AAdd(aRetSIX, {	{'INDICE'		, 'AGC'},;
				{'ORDEM'		, '2'},;
				{'CHAVE'		, 'AGC_FILIAL+AGC_CODENT+AGC_CODSB1+AGC_SEVCOD+AGC_CODORI+AGC_CODEFE+AGC_CODCAT+AGC_CODCAU+AGC_EVENTO+AGC_INIVIG+AGC_FIMVIG+AGC_STATUS+AGC_GRUPO'},;
				{'DESCRICAO'	, 'Codigo+Chave+Criticidade+Origem+Efeito+Categoria+Causa+Evento+IniVigencia+FimVigencia+Status+Equipe'},;
				{'DESCSPA'		, 'Codigo+Chave+Criticidade+Origem+Efeito+Categoria+Causa+Evento+IniVigencia+FimVigencia+Status+Equipe'},;
				{'DESCENG'		, 'Codigo+Chave+Criticidade+Origem+Efeito+Categoria+Causa+Evento+IniVigencia+FimVigencia+Status+Equipe'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})			
		
AAdd(aRetSIX, {	{'INDICE'		, 'AGD'},;
				{'ORDEM'		, '1'},;
				{'CHAVE'		, 'AGD_FILIAL+AGD_COD+AGD_TIPO+AGD_ITEM'},;
				{'DESCRICAO'	, 'Codigo+Tipo+Item'},;
				{'DESCSPA'		, 'Codigo+Tipo+Item'},;
				{'DESCENG'		, 'Codigo+Tipo+Item'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})
			
AAdd(aRetSIX, {	{'INDICE'		, 'SU6'},;
				{'ORDEM'		, '3'},;
				{'CHAVE'		, 'U6_FILIAL+U6_CONTATO+U6_LISTA'},;
				{'DESCRICAO'	, 'Contato+Codigo Lista'},;
				{'DESCSPA'		, 'Contato+Codigo Lista'},;
				{'DESCENG'		, 'Contato+Codigo Lista'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})		
			
If !SIX->(DbSeek("ADK1"))
AAdd(aRetSIX, {	{'INDICE'		, 'ADK'},;
				{'ORDEM'		, '1'},;
				{'CHAVE'		, 'ADK_FILIAL+ADK_COD'},;
				{'DESCRICAO'	, 'Codigo'},;
				{'DESCSPA'		, 'Codigo'},;
				{'DESCENG'		, 'Codigo'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})	
EndIf

If !SIX->(DbSeek("ADK2"))
AAdd(aRetSIX, {	{'INDICE'		, 'ADK'},;
				{'ORDEM'		, '2'},;
				{'CHAVE'		, 'ADK_FILIAL+ADK_NOME'},;
				{'DESCRICAO'	, 'Nome'},;
				{'DESCSPA'		, 'Nome'},;
				{'DESCENG'		, 'Nome'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})
EndIf    

If !SIX->(DbSeek("ADK3"))
AAdd(aRetSIX, {	{'INDICE'		, 'ADK'},;
				{'ORDEM'		, '3'},;
				{'CHAVE'		, 'ADK_FILIAL+ADK_CNPJ'},;
				{'DESCRICAO'	, 'CNPJ'},;
				{'DESCSPA'		, 'CNPJ'},;
				{'DESCENG'		, 'CNPJ'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})
EndIf           

If !SIX->(DbSeek("ADK4"))
AAdd(aRetSIX, {	{'INDICE'		, 'ADK'},;
				{'ORDEM'		, '4'},;
				{'CHAVE'		, 'ADK_FILIAL+ADK_GRUNVE'},;
				{'DESCRICAO'	, 'Grupo Unidade Vendas'},;
				{'DESCSPA'		, 'Grupo Unidade Vendas'},;
				{'DESCENG'		, 'Grupo Unidade Vendas'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})
EndIf

If !SIX->(DbSeek("SU59"))
AAdd(aRetSIX, {	{'INDICE'		, 'SU5'},;
				{'ORDEM'		, '9'},;
				{'CHAVE'		, 'U5_FILIAL+U5_EMAIL'},;
				{'DESCRICAO'	, 'Email'},;
				{'DESCSPA'		, 'Email'},;
				{'DESCENG'		, 'Email'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})
EndIf

If !SIX->(DbSeek("AD22"))
AAdd(aRetSIX, {	{'INDICE'		, 'AD2'},;
				{'ORDEM'		, '2'},;
				{'CHAVE'		, 'AD2_FILIAL+AD2_VEND+AD2_NROPOR+AD2_REVISA'},;
				{'DESCRICAO'	, 'Vendedor+Oportunidade+Revisao'},;
				{'DESCSPA'		, 'Vendedor+Oportunidade+Revisao'},;
				{'DESCENG'		, 'Vendedor+Oportunidade+Revisao'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})
EndIf

If !SIX->(DbSeek("ADL1"))
AAdd(aRetSIX, {	{'INDICE'		, 'ADL'},;
				{'ORDEM'		, '1'},;
				{'CHAVE'		, 'ADL_FILIAL+ADL_CODOPO+ADL_VEND'},;
				{'DESCRICAO'	, 'Oportunidade+Vendedor'},;
				{'DESCSPA'		, 'Oportunidade+Vendedor'},;
				{'DESCENG'		, 'Oportunidade+Vendedor'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})
EndIf

If !SIX->(DbSeek("ADL2"))
AAdd(aRetSIX, {	{'INDICE'		, 'ADL'},;
				{'ORDEM'		, '2'},;
				{'CHAVE'		, 'ADL_FILIAL+ADL_CODORC+ADL_VEND'},;
				{'DESCRICAO'	, 'Orcamento+Vendedor'},;
				{'DESCSPA'		, 'Orcamento+Vendedor'},;
				{'DESCENG'		, 'Orcamento+Vendedor'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})
EndIf

If !SIX->(DbSeek("ADL3"))
AAdd(aRetSIX, {	{'INDICE'		, 'ADL'},;
				{'ORDEM'		, '3'},;
				{'CHAVE'		, 'ADL_FILIAL+ADL_CODPRO+ADL_VEND'},;
				{'DESCRICAO'	, 'Proposta+Vendedor'},;
				{'DESCSPA'		, 'Proposta+Vendedor'},;
				{'DESCENG'		, 'Proposta+Vendedor'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})
EndIf

If !SIX->(DbSeek("ADL4"))
AAdd(aRetSIX, {	{'INDICE'		, 'ADL'},;
				{'ORDEM'		, '4'},;
				{'CHAVE'		, 'ADL_FILIAL+ADL_VEND+ADL_FILENT+ADL_ENTIDA+ADL_CODENT+ADL_LOJENT'},;
				{'DESCRICAO'	, 'Fil.Ent+Vendedor+Entidade+Codigo+Loja'},;
				{'DESCSPA'		, 'Fil.Ent+Vendedor+Entidade+Codigo+Loja'},;
				{'DESCENG'		, 'Fil.Ent+Vendedor+Entidade+Codigo+Loja'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})
EndIf

If !SIX->(DbSeek("ADL5"))
AAdd(aRetSIX, {	{'INDICE'		, 'ADL'},;
				{'ORDEM'		, '5'},;
				{'CHAVE'		, 'ADL_FILIAL+ADL_FILENT+ADL_ENTIDA+ADL_CODENT+ADL_LOJENT'},;
				{'DESCRICAO'	, 'Fil.Ent+Entidade+Codigo+Loja'},;
				{'DESCSPA'		, 'Fil.Ent+Entidade+Codigo+Loja'},;
				{'DESCENG'		, 'Fil.Ent+Entidade+Codigo+Loja'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})
EndIf

If !SIX->(DbSeek("ACH5"))	
AAdd(aRetSIX, {	{'INDICE'		, 'ACH'},;
				{'ORDEM'		, '5'},;
				{'CHAVE'		, 'ACH_FILIAL+ACH_VEND+ACH_CODIGO+ACH_LOJA'},;
				{'DESCRICAO'	, 'Fil.Ent+Vendedor+Codigo+Loja'},;
				{'DESCSPA'		, 'Fil.Ent+Vendedor+Codigo+Loja'},;
				{'DESCENG'		, 'Fil.Ent+Vendedor+Codigo+Loja'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})
EndIf

If !SIX->(DbSeek("AD22"))
AAdd(aRetSIX, {	{'INDICE'		, 'AD2'},;
				{'ORDEM'		, '2'},;
				{'CHAVE'		, 'AD2_FILIAL+AD2_VEND+AD2_NROPOR+AD2_REVISA'},;
				{'DESCRICAO'	, 'Vendedor+Oportunidade+Revisao'},;
				{'DESCSPA'		, 'Vendedor+Oportunidade+Revisao'},;
				{'DESCENG'		, 'Vendedor+Oportunidade+Revisao'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})
EndIf

If !SIX->(DbSeek("ADL1"))
AAdd(aRetSIX, {	{'INDICE'		, 'ADL'},;
				{'ORDEM'		, '1'},;
				{'CHAVE'		, 'ADL_FILIAL+ADL_CODOPO+ADL_VEND'},;
				{'DESCRICAO'	, 'Oportunidade+Vendedor'},;
				{'DESCSPA'		, 'Oportunidade+Vendedor'},;
				{'DESCENG'		, 'Oportunidade+Vendedor'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})
EndIf

If !SIX->(DbSeek("ADL2"))
AAdd(aRetSIX, {	{'INDICE'		, 'ADL'},;
				{'ORDEM'		, '2'},;
				{'CHAVE'		, 'ADL_FILIAL+ADL_CODORC+ADL_VEND'},;
				{'DESCRICAO'	, 'Orcamento+Vendedor'},;
				{'DESCSPA'		, 'Orcamento+Vendedor'},;
				{'DESCENG'		, 'Orcamento+Vendedor'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})
EndIf

If !SIX->(DbSeek("ADL3"))
AAdd(aRetSIX, {	{'INDICE'		, 'ADL'},;
				{'ORDEM'		, '3'},;
				{'CHAVE'		, 'ADL_FILIAL+ADL_CODPRO+ADL_VEND'},;
				{'DESCRICAO'	, 'Proposta+Vendedor'},;
				{'DESCSPA'		, 'Proposta+Vendedor'},;
				{'DESCENG'		, 'Proposta+Vendedor'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})
EndIf

If !SIX->(DbSeek("ADL4"))
AAdd(aRetSIX, {	{'INDICE'		, 'ADL'},;
				{'ORDEM'		, '4'},;
				{'CHAVE'		, 'ADL_FILIAL+ADL_VEND+ADL_FILENT+ADL_ENTIDA+ADL_CODENT+ADL_LOJENT'},;
				{'DESCRICAO'	, 'Fil.Ent+Vendedor+Entidade+Codigo+Loja'},;
				{'DESCSPA'		, 'Fil.Ent+Vendedor+Entidade+Codigo+Loja'},;
				{'DESCENG'		, 'Fil.Ent+Vendedor+Entidade+Codigo+Loja'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})
EndIf

If !SIX->(DbSeek("ADL5"))
AAdd(aRetSIX, {	{'INDICE'		, 'ADL'},;
				{'ORDEM'		, '5'},;
				{'CHAVE'		, 'ADL_FILIAL+ADL_FILENT+ADL_ENTIDA+ADL_CODENT+ADL_LOJENT'},;
				{'DESCRICAO'	, 'Fil.Ent+Entidade+Codigo+Loja'},;
				{'DESCSPA'		, 'Fil.Ent+Entidade+Codigo+Loja'},;
				{'DESCENG'		, 'Fil.Ent+Entidade+Codigo+Loja'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})
EndIf

If !SIX->(DbSeek("ADL6"))
AAdd(aRetSIX, {	{'INDICE'		, 'ADL6'},;
				{'ORDEM'		, '6'},;
				{'CHAVE'		, 'ADL_FILIAL+ADL_NIVE01+ADL_FILENT+ADL_ENTIDA+ADL_CODENT+ADL_LOJENT'},;
				{'DESCRICAO'	, 'Filial+Nivel+Fil.Ent+Entidade+Codigo+Loja'},;
				{'DESCSPA'		, 'Filial+Nivel+Fil.Ent+Entidade+Codigo+Loja'},;
				{'DESCENG'		, 'Filial+Nivel+Fil.Ent+Entidade+Codigo+Loja'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})
EndIf

If !SIX->(DbSeek("ADL7"))
AAdd(aRetSIX, {	{'INDICE'		, 'ADL'},;
				{'ORDEM'		, '7'},;
				{'CHAVE'		, 'ADL_FILIAL+ADL_NIVE02+ADL_FILENT+ADL_ENTIDA+ADL_CODENT+ADL_LOJENT'},;
				{'DESCRICAO'	, 'Filial+Nivel+Fil.Ent+Entidade+Codigo+Loja'},;
				{'DESCSPA'		, 'Filial+Nivel+Fil.Ent+Entidade+Codigo+Loja'},;
				{'DESCENG'		, 'Filial+Nivel+Fil.Ent+Entidade+Codigo+Loja'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})

EndIf  

If !SIX->(DbSeek("ADL8"))
AAdd(aRetSIX, {	{'INDICE'		, 'ADL'},;
				{'ORDEM'		, '8'},;
				{'CHAVE'		, 'ADL_FILIAL+ADL_NIVE03+ADL_FILENT+ADL_ENTIDA+ADL_CODENT+ADL_LOJENT'},;
				{'DESCRICAO'	, 'Filial+Nivel+Fil.Ent+Entidade+Codigo+Loja'},;
				{'DESCSPA'		, 'Filial+Nivel+Fil.Ent+Entidade+Codigo+Loja'},;
				{'DESCENG'		, 'Filial+Nivel+Fil.Ent+Entidade+Codigo+Loja'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})
EndIf   

If !SIX->(DbSeek("ADL9"))
AAdd(aRetSIX, {	{'INDICE'		, 'ADL'},;
				{'ORDEM'		, '9'},;
				{'CHAVE'		, 'ADL_FILIAL+ADL_NIVE04+ADL_FILENT+ADL_ENTIDA+ADL_CODENT+ADL_LOJENT'},;
				{'DESCRICAO'	, 'Filial+Nivel+Fil.Ent+Entidade+Codigo+Loja'},;
				{'DESCSPA'		, 'Filial+Nivel+Fil.Ent+Entidade+Codigo+Loja'},;
				{'DESCENG'		, 'Filial+Nivel+Fil.Ent+Entidade+Codigo+Loja'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})
EndIf   

If !SIX->(DbSeek("ADLA"))
AAdd(aRetSIX, {	{'INDICE'		, 'ADL'},;
				{'ORDEM'		, 'A'},;
				{'CHAVE'		, 'ADL_FILIAL+ADL_NIVE05+ADL_FILENT+ADL_ENTIDA+ADL_CODENT+ADL_LOJENT'},;
				{'DESCRICAO'	, 'Filial+Nivel+Fil.Ent+Entidade+Codigo+Loja'},;
				{'DESCSPA'		, 'Filial+Nivel+Fil.Ent+Entidade+Codigo+Loja'},;
				{'DESCENG'		, 'Filial+Nivel+Fil.Ent+Entidade+Codigo+Loja'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})
EndIf  

If !SIX->(DbSeek("ADLB"))
AAdd(aRetSIX, {	{'INDICE'		, 'ADL'},;
				{'ORDEM'		, 'B'},;
				{'CHAVE'		, 'ADL_FILIAL+ADL_NIVE06+ADL_FILENT+ADL_ENTIDA+ADL_CODENT+ADL_LOJENT'},;
				{'DESCRICAO'	, 'Filial+Nivel+Fil.Ent+Entidade+Codigo+Loja'},;
				{'DESCSPA'		, 'Filial+Nivel+Fil.Ent+Entidade+Codigo+Loja'},;
				{'DESCENG'		, 'Filial+Nivel+Fil.Ent+Entidade+Codigo+Loja'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})
EndIf  

If !SIX->(DbSeek("ADLC"))
AAdd(aRetSIX, {	{'INDICE'		, 'ADL'},;
				{'ORDEM'		, 'C'},;
				{'CHAVE'		, 'ADL_FILIAL+ADL_NIVE07+ADL_FILENT+ADL_ENTIDA+ADL_CODENT+ADL_LOJENT'},;
				{'DESCRICAO'	, 'Filial+Nivel+Fil.Ent+Entidade+Codigo+Loja'},;
				{'DESCSPA'		, 'Filial+Nivel+Fil.Ent+Entidade+Codigo+Loja'},;
				{'DESCENG'		, 'Filial+Nivel+Fil.Ent+Entidade+Codigo+Loja'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})
EndIf  

If !SIX->(DbSeek("ADLD"))
AAdd(aRetSIX, {	{'INDICE'		, 'ADL'},;
				{'ORDEM'		, 'D'},;
				{'CHAVE'		, 'ADL_FILIAL+ADL_NIVE01+ADL_CODOPO'},;
				{'DESCRICAO'	, 'Filial+Nivel+Oportunidade'},;
				{'DESCSPA'		, 'Filial+Nivel+Oportunidade'},;
				{'DESCENG'		, 'Filial+Nivel+Oportunidade'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})
EndIf

If !SIX->(DbSeek("ADLE"))
AAdd(aRetSIX, {	{'INDICE'		, 'ADL'},;
				{'ORDEM'		, 'E'},;
				{'CHAVE'		, 'ADL_FILIAL+ADL_NIVE02+ADL_CODOPO'},;
				{'DESCRICAO'	, 'Filial+Nivel+Oportunidade'},;
				{'DESCSPA'		, 'Filial+Nivel+Oportunidade'},;
				{'DESCENG'		, 'Filial+Nivel+Oportunidade'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})
EndIf

If !SIX->(DbSeek("ADLF"))
AAdd(aRetSIX, {	{'INDICE'		, 'ADL'},;
				{'ORDEM'		, 'F'},;
				{'CHAVE'		, 'ADL_FILIAL+ADL_NIVE03+ADL_CODOPO'},;
				{'DESCRICAO'	, 'Filial+Nivel+Oportunidade'},;
				{'DESCSPA'		, 'Filial+Nivel+Oportunidade'},;
				{'DESCENG'		, 'Filial+Nivel+Oportunidade'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})
EndIf

If !SIX->(DbSeek("ADLG"))
AAdd(aRetSIX, {	{'INDICE'		, 'ADL'},;
				{'ORDEM'		, 'G'},;
				{'CHAVE'		, 'ADL_FILIAL+ADL_NIVE04+ADL_CODOPO'},;
				{'DESCRICAO'	, 'Filial+Nivel+Oportunidade'},;
				{'DESCSPA'		, 'Filial+Nivel+Oportunidade'},;
				{'DESCENG'		, 'Filial+Nivel+Oportunidade'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})
EndIf

If !SIX->(DbSeek("ADLH"))
AAdd(aRetSIX, {	{'INDICE'		, 'ADL'},;
				{'ORDEM'		, 'H'},;
				{'CHAVE'		, 'ADL_FILIAL+ADL_NIVE05+ADL_CODOPO'},;
				{'DESCRICAO'	, 'Filial+Nivel+Oportunidade'},;
				{'DESCSPA'		, 'Filial+Nivel+Oportunidade'},;
				{'DESCENG'		, 'Filial+Nivel+Oportunidade'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})
EndIf

If !SIX->(DbSeek("ADLI"))
AAdd(aRetSIX, {	{'INDICE'		, 'ADL'},;
				{'ORDEM'		, 'I'},;
				{'CHAVE'		, 'ADL_FILIAL+ADL_NIVE06+ADL_CODOPO'},;
				{'DESCRICAO'	, 'Filial+Nivel+Oportunidade'},;
				{'DESCSPA'		, 'Filial+Nivel+Oportunidade'},;
				{'DESCENG'		, 'Filial+Nivel+Oportunidade'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})
EndIf

If !SIX->(DbSeek("ADLJ"))
AAdd(aRetSIX, {	{'INDICE'		, 'ADL'},;
				{'ORDEM'		, 'J'},;
				{'CHAVE'		, 'ADL_FILIAL+ADL_NIVE07+ADL_CODOPO'},;
				{'DESCRICAO'	, 'Filial+Nivel+Oportunidade'},;
				{'DESCSPA'		, 'Filial+Nivel+Oportunidade'},;
				{'DESCENG'		, 'Filial+Nivel+Oportunidade'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})
EndIf

If !SIX->(DbSeek("ACH5"))	
AAdd(aRetSIX, {	{'INDICE'		, 'ACH'},;
				{'ORDEM'		, '5'},;
				{'CHAVE'		, 'ACH_FILIAL+ACH_VEND+ACH_CODIGO+ACH_LOJA'},;
				{'DESCRICAO'	, 'Fil.Ent+Vendedor+Codigo+Loja'},;
				{'DESCSPA'		, 'Fil.Ent+Vendedor+Codigo+Loja'},;
				{'DESCENG'		, 'Fil.Ent+Vendedor+Codigo+Loja'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})
EndIf

AAdd(aRetSIX, {	{'INDICE'		, 'SKA'},;
				{'ORDEM'		, '1'},;
				{'CHAVE'		, 'KA_FILIAL+KA_CODIGO'},;
				{'DESCRICAO'	, 'CODIGO'},;
				{'DESCSPA'		, 'CODIGO'},;
				{'DESCENG'		, 'CODIGO'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})

AAdd(aRetSIX, {	{'INDICE'		, 'SKB'},;
				{'ORDEM'		, '1'},;
				{'CHAVE'		, 'KB_FILIAL+KB_CODTELE'},;
				{'DESCRICAO'	, 'CODIGO'},;
				{'DESCSPA'		, 'CODIGO'},;
				{'DESCENG'		, 'CODIGO'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})
		
AAdd(aRetSIX, {	{'INDICE'		, 'SKB'},;
				{'ORDEM'		, '2'},;
				{'CHAVE'		, 'KB_FILIAL+KB_CODTELE+KB_CODIGO'},;
				{'DESCRICAO'	, 'CODIGO'},;
				{'DESCSPA'		, 'CODIGO'},;
				{'DESCENG'		, 'CODIGO'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})			
				
AAdd(aRetSIX, {	{'INDICE'		, 'SKJ'},;
				{'ORDEM'		, '1'},;
				{'CHAVE'		, 'KJ_FILIAL+KJ_CODIGO'},;
				{'DESCRICAO'	, 'CODIGO'},;
				{'DESCSPA'		, 'CODIGO'},;
				{'DESCENG'		, 'CODIGO'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})	
			
AAdd(aRetSIX, {	{'INDICE'		, 'SKJ'},;
				{'ORDEM'		, '2'},;
				{'CHAVE'		, 'KJ_FILIAL+KJ_CODTELE'},;
				{'DESCRICAO'	, 'CODIGO'},;
				{'DESCSPA'		, 'CODIGO'},;
				{'DESCENG'		, 'CODIGO'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})			
					
AAdd(aRetSIX, {	{'INDICE'		, 'SKJ'},;
				{'ORDEM'		, '3'},;
				{'CHAVE'		, 'KJ_FILIAL+KJ_CODTELE+KJ_CODIGO'},;
				{'DESCRICAO'	, 'CODIGO'},;
				{'DESCSPA'		, 'CODIGO'},;
				{'DESCENG'		, 'CODIGO'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})	

AAdd(aRetSIX, {	{'INDICE'		, 'SKJ'},;
				{'ORDEM'		, '4'},;
				{'CHAVE'		, 'KJ_FILIAL+KJ_CODTELE+KJ_TIPO'},;
				{'DESCRICAO'	, 'CODIGO+TIPO'},;
				{'DESCSPA'		, 'CODIGO+TIPO'},;
				{'DESCENG'		, 'CODIGO+TIPO'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'N'}; 
			})			
		
AAdd(aRetSIX, {	{'INDICE'		, 'SKW'},;
				{'ORDEM'		, '1'},;
				{'CHAVE'		, 'KW_FILIAL+KW_CODIGO'},;
				{'DESCRICAO'	, 'Cod.Workflow'},;
				{'DESCSPA'		, 'Cod.Workflow'},;
				{'DESCENG'		, 'Cod.Workflow'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})
		
AAdd(aRetSIX, {	{'INDICE'		, 'SKW'},;
				{'ORDEM'		, '2'},;
				{'CHAVE'		, 'KW_FILIAL+KW_INTERID'},;
				{'DESCRICAO'	, 'Cod.Interno'},;
				{'DESCSPA'		, 'Cod.Interno'},;
				{'DESCENG'		, 'Cod.Interno'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})
	
AAdd(aRetSIX, {	{'INDICE'		, 'SKY'},;
				{'ORDEM'		, '1'},;
				{'CHAVE'		, 'KY_FILIAL+KY_CODIGO'},;
				{'DESCRICAO'	, 'Codigo'},;
				{'DESCSPA'		, 'Codigo'},;
				{'DESCENG'		, 'Codigo'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})			
		
AAdd(aRetSIX, {	{'INDICE'		, 'ADW'},;
				{'ORDEM'		, '1'},;
				{'CHAVE'		, 'ADW_FILIAL+ADW_CODIGO+ADW_PROCES'},;
				{'DESCRICAO'	, 'Codigo+Processo CRM'},;
				{'DESCSPA'		, 'Codigo+Processo CRM'},;
				{'DESCENG'		, 'Codigo+Processo CRM'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})			
						
AAdd(aRetSIX, {	{'INDICE'		, 'ADW'},;
				{'ORDEM'		, '2'},;
				{'CHAVE'		, 'ADW_FILIAL+ADW_PROCES'},;
				{'DESCRICAO'	, 'Processo CRM'},;
				{'DESCSPA'		, 'Processo CRM'},;
				{'DESCENG'		, 'Processo CRM'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})	

AAdd(aRetSIX, {	{'INDICE'		, 'ADE'},;
				{'ORDEM'		, '1'},;
				{'CHAVE'		, 'ADE_FILIAL+ADE_CODIGO'},;
				{'DESCRICAO'	, 'Chamado'},;
				{'DESCSPA'		, 'Chamado'},;
				{'DESCENG'		, 'Chamado'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})			
	 
AAdd(aRetSIX, {	{'INDICE'		, 'ADE'},;
				{'ORDEM'		, '2'},;
				{'CHAVE'		, 'ADE_FILIAL+ADE_OPERAD+ADE_GRUPO'},;
				{'DESCRICAO'	, 'Analista+Equipe'},;
				{'DESCSPA'		, 'Analista+Equipe'},;
				{'DESCENG'		, 'Analista+Equipe'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'N'}; 
			})
						
AAdd(aRetSIX, {	{'INDICE'		, 'ADE'},;
				{'ORDEM'		, '3'},;
				{'CHAVE'		, 'ADE_FILIAL+ ADE_GRUPO+ADE_OPERAD'},;
				{'DESCRICAO'	, 'Equipe+Analista'},;
				{'DESCSPA'		, 'Equipe+Analista'},;
				{'DESCENG'		, 'Equipe+Analista'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'N'}; 
			})
			
AAdd(aRetSIX, {	{'INDICE'		, 'ADE'},;
				{'ORDEM'		, '4'},;
				{'CHAVE'		, 'ADE_FILIAL+ ADE_CHANEX'},;
				{'DESCRICAO'	, 'Ch. Associad'},;
				{'DESCSPA'		, 'Ch. Associad'},;
				{'DESCENG'		, 'Ch. Associad'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'N'}; 
			})						
			
AAdd(aRetSIX, {	{'INDICE'		, 'ADE'},;
				{'ORDEM'		, '5'},;
				{'CHAVE'		, "ADE_FILIAL+ADE_DTEXPI"},;
				{'DESCRICAO'	, 'Data SLA'},;
				{'DESCSPA'		, 'Data SLA'},;
				{'DESCENG'		, 'Data SLA'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})	
			
AAdd(aRetSIX, {	{'INDICE'		, 'ADE'},;
				{'ORDEM'		, '6'},;
				{'CHAVE'		, "ADE_FILIAL+ADE_CODIGO+ADE_GRUPO+ADE_DATA+ADE_STATUS"},;
				{'DESCRICAO'	, 'Chamado+Equipe+Dt Abertura+Status'},;
				{'DESCSPA'		, 'Chamado+Equipe+Dt Abertura+Status'},;
				{'DESCENG'		, 'Chamado+Equipe+Dt Abertura+Status'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'N'}; 
			})												
			
AAdd(aRetSIX, {	{'INDICE'		, 'ADE'},;
				{'ORDEM'		, '7'},;
				{'CHAVE'		, "ADE_FILIAL+ADE_CODIGO+ADE_GRUPO+ADE_DATA+ADE_STATUS+ADE_CHAVE+ADE_ENTIDA"},;
				{'DESCRICAO'	, 'Chamado+Equipe+Dt Abertura+Status+Cod Entidade+Entidade'},;
				{'DESCSPA'		, 'Chamado+Equipe+Dt Abertura+Status+Cod Entidade+Entidade'},;
				{'DESCENG'		, 'Chamado+Equipe+Dt Abertura+Status+Cod Entidade+Entidade'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'N'}; 
			})	 			
 			
AAdd(aRetSIX, {	{'INDICE'		, 'ADE'},;
				{'ORDEM'		, '8'},;
				{'CHAVE'		, "ADE_FILIAL+ADE_CODIGO+ADE_GRUPO+ADE_DATA+ADE_STATUS+ADE_OPERAD"},;
				{'DESCRICAO'	, 'Chamado+Equipe+Dt Abertura+Status+Analista'},;
				{'DESCSPA'		, 'Chamado+Equipe+Dt Abertura+Status+Analista'},;
				{'DESCENG'		, 'Chamado+Equipe+Dt Abertura+Status+Analista'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'N'}; 
			})			
									
AAdd(aRetSIX, {	{'INDICE'		, 'ADE'},;
				{'ORDEM'		, '9'},;
				{'CHAVE'		, "ADE_FILIAL+ADE_STATUS"},;
				{'DESCRICAO'	, 'Status'},;
				{'DESCSPA'		, 'Status'},;
				{'DESCENG'		, 'Status'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})			
 			
AAdd(aRetSIX, {	{'INDICE'		, 'ADE'},;
				{'ORDEM'		, 'A'},;
				{'CHAVE'		, "ADE_FILIAL+ADE_GRUPO+ADE_CODIGO+ADE_DATA+ADE_STATUS"},;
				{'DESCRICAO'	, 'Equipe+Chamado+Dt Abertura+Status'},;
				{'DESCSPA'		, 'Equipe+Chamado+Dt Abertura+Status'},;
				{'DESCENG'		, 'Equipe+Chamado+Dt Abertura+Status'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'N'}; 
			})		
			
AAdd(aRetSIX, {	{'INDICE'		, 'ADE'},;
				{'ORDEM'		, 'B'},;
				{'CHAVE'		, "ADE_FILIAL+ADE_DATA+ADE_CODIGO+ADE_CHAVE+ADE_ENTIDA+ADE_STATUS"},;
				{'DESCRICAO'	, 'Dt Abertura+Chamado+Chave+Entidade+Status'},;
				{'DESCSPA'		, 'Dt Abertura+Chamado+Chave+Entidade+Status'},;
				{'DESCENG'		, 'Dt Abertura+Chamado+Chave+Entidade+Status'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'N'}; 
			})			
			
AAdd(aRetSIX, {	{'INDICE'		, 'ADE'},;
				{'ORDEM'		, 'C'},;
				{'CHAVE'		, "ADE_FILIAL+ADE_GRUPO+ADE_DATA+ADE_OPERAD+ADE_STATUS+ADE_CODIGO"},;
				{'DESCRICAO'	, 'Equipe+Dt Abertura+Operador+Status+Chamado'},;
				{'DESCSPA'		, 'Equipe+Dt Abertura+Operador+Status+Chamado'},;
				{'DESCENG'		, 'Equipe+Dt Abertura+Operador+Status+Chamado'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'N'}; 
			})
			
AAdd(aRetSIX, {	{'INDICE'		, 'ADE'},;
				{'ORDEM'		, 'D'},;
				{'CHAVE'		, "ADE_FILIAL+ADE_CODIGO+ADE_CODSB1+ADE_ENTIDA+ADE_OPERAD+ADE_DATA+ADE_CHAVE+ADE_GRUPO"},;
				{'DESCRICAO'	, 'Chamado+Produto+Entidade+Operador+Dt Abertura+Chave+Equipe'},;
				{'DESCSPA'		, 'Chamado+Produto+Entidade+Operador+Dt Abertura+Chave+Equipe'},;
				{'DESCENG'		, 'Chamado+Produto+Entidade+Operador+Dt Abertura+Chave+Equipe'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'N'}; 
			})

AAdd(aRetSIX, {	{'INDICE'		, 'ADE'},;
				{'ORDEM'		, 'E'},;
				{'CHAVE'		, "ADE_FILIAL+ADE_CODCON+ADE_DATA+ADE_CODIGO+ADE_OPERAD+ADE_DTEXPI+ADE_STATUS+ADE_CODINC+ADE_SEVCOD+ADE_CHAVE+ADE_ENTIDA+ADE_CODSB1"},;
				{'DESCRICAO'	, 'Contato+Dt Abertura+Chamado+Operador+Dt SLA+Status+Cod Incidente+Criticidade+Chave+Entidade+Produto'},;
				{'DESCSPA'		, 'Contato+Dt Abertura+Chamado+Operador+Dt SLA+Status+Cod Incidente+Criticidade+Chave+Entidade+Produto'},;
				{'DESCENG'		, 'Contato+Dt Abertura+Chamado+Operador+Dt SLA+Status+Cod Incidente+Criticidade+Chave+Entidade+Produto'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'N'}; 
			})											
	 
AAdd(aRetSIX, {	{'INDICE'		, 'ADE'},;
				{'ORDEM'		, 'F'},;
				{'CHAVE'		, "ADE_FILIAL+ADE_CODSB1+ADE_STATUS+ADE_DATA+ADE_CODIGO+ADE_OPERAD+ADE_DTEXPI+ADE_PLVCHV+ADE_CODINC+ADE_SEVCOD+ADE_CHAVE+ADE_ENTIDA"},;
				{'DESCRICAO'	, 'Produto+Status+Dt Abertura+Chamado+Operador+Dt SLA+Resumo+Cod. Incidente+Criticidade+Chave+Entidade'},;
				{'DESCSPA'		, 'Produto+Status+Dt Abertura+Chamado+Operador+Dt SLA+Resumo+Cod. Incidente+Criticidade+Chave+Entidade'},;
				{'DESCENG'		, 'Produto+Status+Dt Abertura+Chamado+Operador+Dt SLA+Resumo+Cod. Incidente+Criticidade+Chave+Entidade'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'N'}; 
			})				
					
AAdd(aRetSIX, {	{'INDICE'		, 'ADE'},;
				{'ORDEM'		, 'G'},;
				{'CHAVE'		, "ADE_FILIAL+ADE_GRUPO+ADE_TIPO+ADE_STATUS+ADE_DATA+ADE_OPERAD"},;
				{'DESCRICAO'	, 'Equipe+Tipo+Status+Dt Abertura+Operador'},;
				{'DESCSPA'		, 'Equipe+Tipo+Status+Dt Abertura+Operador'},;
				{'DESCENG'		, 'Equipe+Tipo+Status+Dt Abertura+Operador'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'N'}; 
			})	
   
AAdd(aRetSIX, {	{'INDICE'		, 'ADE'},;
				{'ORDEM'		, 'I'},;
				{'CHAVE'		, "ADE_FILIAL+ADE_ENTIDA+ADE_GRUPO+ADE_DATA+ADE_CHAVE+ADE_CODSB1+ADE_DTEXPI+ADE_FNC+ADE_ASSUNT+ADE_STATUS+ ADE_OPERAD+ADE_CODIGO+ADE_TIPO"},;
				{'DESCRICAO'	, 'Status+Reg SLA+Dt Abertura+Equipe+Cod Produto+Operador+Dt SLA+Chamado'},;
				{'DESCSPA'		, 'Status+Reg SLA+Dt Abertura+Equipe+Cod Produto+Operador+Dt SLA+Chamado'},;
				{'DESCENG'		, 'Status+Reg SLA+Dt Abertura+Equipe+Cod Produto+Operador+Dt SLA+Chamado'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'N'}; 
			}) 
										
AAdd(aRetSIX, {	{'INDICE'		, 'ADE'},;
				{'ORDEM'		, 'J'},;
				{'CHAVE'		, "ADE_FILIAL+ADE_STATUS+ADE_DATA+ADE_GRUPO+ADE_CODSB1+ADE_OPERAD"},;
				{'DESCRICAO'	, 'Entidade+Equipe+Dt Abertura+Chave+Produto+Dt SLA+Cod FNC+Assunto+Status+Operador+Chamado+Tipo'},;
				{'DESCSPA'		, 'Entidade+Equipe+Dt Abertura+Chave+Produto+Dt SLA+Cod FNC+Assunto+Status+Operador+Chamado+Tipo'},;
				{'DESCENG'		, 'Entidade+Equipe+Dt Abertura+Chave+Produto+Dt SLA+Cod FNC+Assunto+Status+Operador+Chamado+Tipo'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'N'}; 
			}) 			
																
AAdd(aRetSIX, {	{'INDICE'		, 'ADE'},;
				{'ORDEM'		, 'K'},;
				{'CHAVE'		, "ADE_FILIAL+ADE_CODDEC"},;
				{'DESCRICAO'	, 'Status+Dt Abertura+Equipe+Produto+Operador'},;
				{'DESCSPA'		, 'Status+Dt Abertura+Equipe+Produto+Operador'},;
				{'DESCENG'		, 'Status+Dt Abertura+Equipe+Produto+Operador'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'N'}; 
			}) 		
																		
AAdd(aRetSIX, {	{'INDICE'		, 'ADE'},;
				{'ORDEM'		, 'L'},;
				{'CHAVE'		, "ADE_FILIAL+ADE_CHORIG"},;
				{'DESCRICAO'	, 'Cod. Chamado Decrescente'},;
				{'DESCSPA'		, 'Cod. Chamado Decrescente'},;
				{'DESCENG'		, 'Cod. Chamado Decrescente'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			}) 			
				
AAdd(aRetSIX, {	{'INDICE'		, 'ADF'},;
				{'ORDEM'		, '1'},;
				{'CHAVE'		, "ADF_FILIAL+ADF_CODIGO+ADF_ITEM"},;
				{'DESCRICAO'	, 'Chamado+Item'},;
				{'DESCSPA'		, 'Chamado+Item'},;
				{'DESCENG'		, 'Chamado+Item'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})			

AAdd(aRetSIX, {	{'INDICE'		, 'ADF'},;
				{'ORDEM'		, '2'},;
				{'CHAVE'		, "ADF_FILIAL+ADF_CODIGO+ADF_CODSU0+ADF_CODSU7+ADF_CODSU9+ADF_CODSUQ"},;
				{'DESCRICAO'	, 'Chamado+Equipe+Analista+Ocorrencia+Acao'},;
				{'DESCSPA'		, 'Chamado+Equipe+Analista+Ocorrencia+Acao'},;
				{'DESCENG'		, 'Chamado+Equipe+Analista+Ocorrencia+Acao'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'N'}; 
			})
 
AAdd(aRetSIX, {	{'INDICE'		, 'ADF'},;
				{'ORDEM'		, '3'},;
				{'CHAVE'		, "ADF_FILIAL+ADF_DATA+ADF_CODSU7+ADF_CODSU0"},;
				{'DESCRICAO'	, 'Dt Abertura+Operador+Equipe'},;
				{'DESCSPA'		, 'Dt Abertura+Operador+Equipe'},;
				{'DESCENG'		, 'Dt Abertura+Operador+Equipe'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'N'}; 
			})					
			
AAdd(aRetSIX, {	{'INDICE'		, 'SK5'},;
				{'ORDEM'		, '1'},;
				{'CHAVE'		, "K5_FILIAL+K5_CODIGO+K5_ITEM"},;
				{'DESCRICAO'	, 'Registro SLA+Item Reg SLA'},;
				{'DESCSPA'		, 'Registro SLA+Item Reg SLA'},;
				{'DESCENG'		, 'Registro SLA+Item Reg SLA'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})			

AAdd(aRetSIX, {	{'INDICE'		, 'SK5'},;
				{'ORDEM'		, '2'},;
				{'CHAVE'		, "K5_FILIAL+K5_CODIGO+K5_STATUS"},;
				{'DESCRICAO'	, 'Registro SLA+Status'},;
				{'DESCSPA'		, 'Registro SLA+Status'},;
				{'DESCENG'		, 'Registro SLA+Status'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'N'}; 
			})			
   
AAdd(aRetSIX, {	{'INDICE'		, 'SK5'},;
				{'ORDEM'		, '3'},;
				{'CHAVE'		, "K5_FILIAL+K5_CODIGO+K5_CHAVE+K5_HREXPIR+K5_DTEXPIR+K5_STATUS"},;
				{'DESCRICAO'	, 'Codigo+Chave+Hr Exp+Dt Expir+Status'},;
				{'DESCSPA'		, 'Codigo+Chave+Hr Exp+Dt Expir+Status'},;
				{'DESCENG'		, 'Codigo+Chave+Hr Exp+Dt Expir+Status'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'N'}; 
			})
				
AAdd(aRetSIX, {	{'INDICE'		, 'SK6'},;
				{'ORDEM'		, '1'},;
				{'CHAVE'		, "K6_FILIAL+K6_CODSLA"},;
				{'DESCRICAO'	, 'Cod. do SLA'},;
				{'DESCSPA'		, 'Cod. do SLA'},;
				{'DESCENG'		, 'Cod. do SLA'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})			
		
AAdd(aRetSIX, {	{'INDICE'		, 'SK7'},;
				{'ORDEM'		, '1'},;
				{'CHAVE'		, "K7_FILIAL+K7_NOMEENT+K7_CODENT+K7_CODSLA"},;
				{'DESCRICAO'	, 'Nome Entidad+Cod Entidade+Cod. SLA'},;
				{'DESCSPA'		, 'Nome Entidad+Cod Entidade+Cod. SLA'},;
				{'DESCENG'		, 'Nome Entidad+Cod Entidade+Cod. SLA'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})
		
AAdd(aRetSIX, {	{'INDICE'		, 'SK7'},;
				{'ORDEM'		, '2'},;
				{'CHAVE'		, "K7_FILIAL+K7_CODSLA"},;
				{'DESCRICAO'	, 'Cod. SLA'},;
				{'DESCSPA'		, 'Cod. SLA'},;
				{'DESCENG'		, 'Cod. SLA'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'N'}; 
			})			

AAdd(aRetSIX, {	{'INDICE'		, 'SK8'},;
				{'ORDEM'		, '1'},;
				{'CHAVE'		, "K8_FILIAL+K8_CODRESP"},;
				{'DESCRICAO'	, 'Cod. Respons.'},;
				{'DESCSPA'		, 'Cod. Respons.'},;
				{'DESCENG'		, 'Cod. Respons.'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})			

AAdd(aRetSIX, {	{'INDICE'		, 'SK8'},;
				{'ORDEM'		, '2'},;
				{'CHAVE'		, "K8_FILIAL+K8_CODUSU"},;
				{'DESCRICAO'	, 'Cod. Usuario'},;
				{'DESCSPA'		, 'Cod. Usuario'},;
				{'DESCENG'		, 'Cod. Usuario'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})

AAdd(aRetSIX, {	{'INDICE'		, 'SK9'},;
				{'ORDEM'		, '1'},;
				{'CHAVE'		, "K9_FILIAL+K9_SEVERID+K9_CODSLA"},;
				{'DESCRICAO'	, 'Nivel Sever.+Cod. SLA'},;
				{'DESCSPA'		, 'Nivel Sever.+Cod. SLA'},;
				{'DESCENG'		, 'Nivel Sever.+Cod. SLA'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})						

AAdd(aRetSIX, {	{'INDICE'		, 'SK9'},;
				{'ORDEM'		, '2'},;
				{'CHAVE'		, "K9_FILIAL+K9_CODSLA"},;
				{'DESCRICAO'	, 'Cod. SLA'},;
				{'DESCSPA'		, 'Cod. SLA'},;
				{'DESCENG'		, 'Cod. SLA'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'N'}; 
			})				

AAdd(aRetSIX, {	{'INDICE'		, 'SKX'},;
				{'ORDEM'		, '1'},;
				{'CHAVE'		, "KX_FILIAL+KX_NOMEENT"},;
				{'DESCRICAO'	, 'Nome Entid.'},;
				{'DESCSPA'		, 'Nome Entid.'},;
				{'DESCENG'		, 'Nome Entid.'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})
					
AAdd(aRetSIX, {	{'INDICE'		, 'SKK'},;
				{'ORDEM'		, '1'},;
				{'CHAVE'		, "KK_FILIAL+KK_CODSU0"},;
				{'DESCRICAO'	, 'Grupo de Ate'},;
				{'DESCSPA'		, 'Grupo de Ate'},;
				{'DESCENG'		, 'Grupo de Ate'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})			

AAdd(aRetSIX, {	{'INDICE'		, 'SKK'},;
				{'ORDEM'		, '2'},;
				{'CHAVE'		, "KK_FILIAL+KK_CODSKQ"},;
				{'DESCRICAO'	, 'Assunto'},;
				{'DESCSPA'		, 'Assunto'},;
				{'DESCENG'		, 'Assunto'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})			
					
AAdd(aRetSIX, {	{'INDICE'		, 'SKQ'},;
				{'ORDEM'		, '1'},;
				{'CHAVE'		, "KQ_FILIAL+KQ_CODQID"},;
				{'DESCRICAO'	, 'Codigo'},;
				{'DESCSPA'		, 'Codigo'},;
				{'DESCENG'		, 'Codigo'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})			

AAdd(aRetSIX, {	{'INDICE'		, 'SKQ'},;
				{'ORDEM'		, '2'},;
				{'CHAVE'		, "KQ_FILIAL+KQ_CODQID+KQ_CODOCO"},;
				{'DESCRICAO'	, 'Etapa QNC+Ocorrencia'},;
				{'DESCSPA'		, 'Etapa QNC+Ocorrencia'},;
				{'DESCENG'		, 'Etapa QNC+Ocorrencia'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})			
											
AAdd(aRetSIX, {	{'INDICE'		, 'SKQ'},;
				{'ORDEM'		, '3'},;
				{'CHAVE'		, "KQ_FILIAL+KQ_CODOCO"},;
				{'DESCRICAO'	, 'Ocorrencia'},;
				{'DESCSPA'		, 'Ocorrencia'},;
				{'DESCENG'		, 'Ocorrencia'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})			
				
AAdd(aRetSIX, {	{'INDICE'		, 'SUI'},;
				{'ORDEM'		, '1'},;
				{'CHAVE'		, "UI_FILIAL+UI_CODIGO"},;
				{'DESCRICAO'	, 'Codigo'},;
				{'DESCSPA'		, 'Codigo'},;
				{'DESCENG'		, 'Codigo'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})	
		
AAdd(aRetSIX, {	{'INDICE'		, 'SUJ'},;
				{'ORDEM'		, '1'},;
				{'CHAVE'		, "UJ_FILIAL+UJ_CODIGO+UJ_ENTIDA"},;
				{'DESCRICAO'	, 'Codigo+Entidade'},;
				{'DESCSPA'		, 'Codigo+Entidade'},;
				{'DESCENG'		, 'Codigo+Entidade'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})	
		
AAdd(aRetSIX, {	{'INDICE'		, 'SUT'},;
				{'ORDEM'		, '1'},;
				{'CHAVE'		, "UT_FILIAL+UT_CODIGO"},;
				{'DESCRICAO'	, 'Codigo'},;
				{'DESCSPA'		, 'Codigo'},;
				{'DESCENG'		, 'Codigo'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})				
					
AAdd(aRetSIX, {	{'INDICE'		, 'SUU'},;
				{'ORDEM'		, '1'},;
				{'CHAVE'		, "UU_FILIAL+UU_CODSUT"},;
				{'DESCRICAO'	, 'Codigo'},;
				{'DESCSPA'		, 'Codigo'},;
				{'DESCENG'		, 'Codigo'},;
				{'PROPRI'		, 'S'},;
				{'F3'			, ''},;
				{'NICKNAME'		, ''},;
				{'SHOWPESQ'		, 'S'}; 
			})			
							
			
Return(aRetSIX)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³   AtuSX7 ³ Autor ³ Vendas - CRM          ³Data  ³18/01/2009|±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de processamento da gravacao do SX7 - Indices        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Atualizacao SIGATMK                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AtuSX7()
Local aRetSX7 	:= {}
Local cNum		:= "000"

AAdd(aRetSX7, {	{'X7_CAMPO'		, 'ADJ_PROD'},;
				{'X7_SEQUENC'	, '001'},;
				{'X7_REGRA'		, 'SB1->B1_DESC'},;
				{'X7_CDOMIN'	, 'ADJ_DPROD'},;
				{'X7_TIPO'		, 'P'},;
				{'X7_SEEK'		, 'S'},;
				{'X7_ALIAS'		, 'SB1'},;
				{'X7_ORDEM'		, 1},;
				{'X7_CHAVE'		, "xFilial('SB1')+M->ADJ_PROD"},;
				{'X7_CONDIC'	, ''},; 
				{'X7_PROPRI'	, 'S'}; 
			})
			
AAdd(aRetSX7, {	{'X7_CAMPO'		, 'ADJ_PROD'},;
				{'X7_SEQUENC'	, '002'},;
				{'X7_REGRA'		, 'A600TabPreco(M->AD1_TABELA,M->ADJ_PROD)'},;
				{'X7_CDOMIN'	, 'ADJ_PRUNIT'},;
				{'X7_TIPO'		, 'P'},;
				{'X7_SEEK'		, 'N'},;
				{'X7_ALIAS'		, ''},;
				{'X7_ORDEM'		, 0},;
				{'X7_CHAVE'		, ""},;
				{'X7_CONDIC'	, "FindFunction('A600TabPreco')"},; 
				{'X7_PROPRI'	, ''}; 
			})			

AAdd(aRetSX7, {	{'X7_CAMPO'		, 'ADJ_CATEG'},;
				{'X7_SEQUENC'	, '001'},;
				{'X7_REGRA'		, 'ACU->ACU_DESC'},;
				{'X7_CDOMIN'	, 'ADJ_DCATEG'},;
				{'X7_TIPO'		, 'P'},;
				{'X7_SEEK'		, 'S'},;
				{'X7_ALIAS'		, 'ACU'},;
				{'X7_ORDEM'		, 1},;
				{'X7_CHAVE'		, "xFilial('ACU')+M->ADJ_CATEG"},;
				{'X7_CONDIC'	, ""},; 
				{'X7_PROPRI'	, 'S'}; 
			})			
			
AAdd(aRetSX7, {	{'X7_CAMPO'		, 'AD5_CODCLI'},;
				{'X7_SEQUENC'	, '004'},;
				{'X7_REGRA'		, ''},;
				{'X7_CDOMIN'	, 'AD5_PROSPE'},;
				{'X7_TIPO'		, 'P'},;
				{'X7_SEEK'		, ''},;
				{'X7_ALIAS'		, ''},;
				{'X7_ORDEM'		, 0},;
				{'X7_CHAVE'		, ""},;
				{'X7_CONDIC'	, "!Empty(M->AD5_CODCLI)"},; 
				{'X7_PROPRI'	, 'S'}; 
			})	 
			
AAdd(aRetSX7, {	{'X7_CAMPO'		, 'AD5_CODCLI'},;
				{'X7_SEQUENC'	, '005'},;
				{'X7_REGRA'		, ''},;
				{'X7_CDOMIN'	, 'AD5_LOJPRO'},;
				{'X7_TIPO'		, 'P'},;
				{'X7_SEEK'		, ''},;
				{'X7_ALIAS'		, ''},;
				{'X7_ORDEM'		, 0},;
				{'X7_CHAVE'		, ""},;
				{'X7_CONDIC'	, "!Empty(M->AD5_CODCLI)"},; 
				{'X7_PROPRI'	, 'S'}; 
			})	

AAdd(aRetSX7, {	{'X7_CAMPO'		, 'U0_GRPSUP'},;
				{'X7_SEQUENC'	, '001'},;
				{'X7_REGRA'		, "POSICIONE('SU0',1,xFilial('SU0')+M->U0_GRPSUP, 'U0_NOME')"},;
				{'X7_CDOMIN'	, 'U0_DESCSUP'},;
				{'X7_TIPO'		, 'P'},;
				{'X7_SEEK'		, 'N'},;
				{'X7_ALIAS'		, ''},;
				{'X7_ORDEM'		, 0},;
				{'X7_CHAVE'		, ""},;
				{'X7_CONDIC'	, "!Empty(M->AD5_CODCLI)"},; 
				{'X7_PROPRI'	, 'S'}; 
			})	

AAdd(aRetSX7, {	{'X7_CAMPO'		, 'AG8_COD'},;
				{'X7_SEQUENC'	, '001'},;
				{'X7_REGRA'		, "Tk510JRetDesc()"},;
				{'X7_CDOMIN'	, 'AG8_DESCRI'},;
				{'X7_TIPO'		, 'P'},;
				{'X7_SEEK'		, 'N'},;
				{'X7_ALIAS'		, ''},;
				{'X7_ORDEM'		, 0},;
				{'X7_CHAVE'		, ""},;
				{'X7_CONDIC'	, "!Empty(M->AD5_CODCLI)"},; 
				{'X7_PROPRI'	, 'S'}; 
			})

AAdd(aRetSX7, {	{'X7_CAMPO'		, 'AGA_PAIS'},;
				{'X7_SEQUENC'	, '001'},;
				{'X7_REGRA'		, "M->AGA_PAISDES:=SYA->YA_DESCR"},;
				{'X7_CDOMIN'	, 'AGA_PAISDES'},;
				{'X7_TIPO'		, 'P'},;
				{'X7_SEEK'		, 'S'},;
				{'X7_ALIAS'		, 'SYA'},;
				{'X7_ORDEM'		, 1},;
				{'X7_CHAVE'		, 'xFilial("SYA")+M->AGA_PAIS'},;
				{'X7_CONDIC'	, "A70PaisGat()"},; 
				{'X7_PROPRI'	, 'S'}; 
			})
			
AAdd(aRetSX7, {	{'X7_CAMPO'		, 'AGD_CODSU9'},;
				{'X7_SEQUENC'	, '001'},;
				{'X7_REGRA'		, "POSICIONE('SU9', 2, xFilial('SU9')+M->AGD_CODSU9,'U9_DESC')"},;
				{'X7_CDOMIN'	, 'AGD_NMSU9'},;
				{'X7_TIPO'		, 'P'},;
				{'X7_SEEK'		, 'N'},;
				{'X7_ALIAS'		, ''},;
				{'X7_ORDEM'		, 0},;
				{'X7_CHAVE'		, ''},;
				{'X7_CONDIC'	, ""},; 
				{'X7_PROPRI'	, 'S'}; 
			})
		
AAdd(aRetSX7, {	{'X7_CAMPO'		, 'AGD_CODSUQ'},;
				{'X7_SEQUENC'	, '001'},;
				{'X7_REGRA'		, "POSICIONE('SUQ', 1, xFilial('SUQ')+M->AGD_CODSUQ,'UQ_DESC')"},;
				{'X7_CDOMIN'	, 'AGD_NMSUQ'},;
				{'X7_TIPO'		, 'P'},;
				{'X7_SEEK'		, 'N'},;
				{'X7_ALIAS'		, ''},;
				{'X7_ORDEM'		, 0},;
				{'X7_CHAVE'		, ''},;
				{'X7_CONDIC'	, ""},; 
				{'X7_PROPRI'	, 'S'}; 
			})

DbSelectArea( "SX7" )
DbSetOrder( 1 )
If DBSeek( "UE", .T. )
	DBSkip(-1)
	If "UD" $ X7_CAMPO
		cNum := X7_SEQUENC
	EndIf
EndIf
If !DbSeek( "UD_SOLUCAO" )
	cNum := Soma1( cNum, 3 )
	AAdd(aRetSX7, {	{'X7_CAMPO'		, 'UD_SOLUCAO'},;
				{'X7_SEQUENC'	, cNum},;
				{'X7_REGRA'		, "TK272GAcao()"},;
				{'X7_CDOMIN'	, 'UD_NSERIE'},;
				{'X7_TIPO'		, 'P'},;
				{'X7_SEEK'		, 'N'},;
				{'X7_ALIAS'		, ''},;
				{'X7_ORDEM'		, 0},;
				{'X7_CHAVE'		, ''},;
				{'X7_CONDIC'	, ""},; 
				{'X7_PROPRI'	, 'S'}; 
			})	
EndIf

AAdd(aRetSX7, {	{'X7_CAMPO'		, 'AD2_VEND'},;
				{'X7_SEQUENC'	, '002'},;
				{'X7_REGRA'		, "Ft300Cargo(M->AD2_VEND)"},;
				{'X7_CDOMIN'	, 'AD2_CARGO'},;
				{'X7_TIPO'		, 'P'},;
				{'X7_SEEK'		, ''},;
				{'X7_ALIAS'		, ''},;
				{'X7_ORDEM'		, 0},;
				{'X7_CHAVE'		, ''},;
				{'X7_CONDIC'	, ""},; 
				{'X7_PROPRI'	, 'S'}; 
				})	

AAdd(aRetSX7, {	{'X7_CAMPO'		, 'AD7_HORA1'},;
				{'X7_SEQUENC'	, '001'},;
				{'X7_REGRA'		, "Ft320SomHr(M->AD7_HORA1)"},;
				{'X7_CDOMIN'	, 'AD7_HORA2'},;
				{'X7_TIPO'		, 'P'},;
				{'X7_SEEK'		, ''},;
				{'X7_ALIAS'		, ''},;
				{'X7_ORDEM'		, 0},;
				{'X7_CHAVE'		, ''},;
				{'X7_CONDIC'	, ""},; 
				{'X7_PROPRI'	, 'S'}; 
				})

AAdd(aRetSX7, {	{'X7_CAMPO'		, 'AD8_DTINI'},;
				{'X7_SEQUENC'	, '001'},;
				{'X7_REGRA'		, "M->AD8_DTINI"},;
				{'X7_CDOMIN'	, 'AD8_DTFIM'},;
				{'X7_TIPO'		, 'P'},;
				{'X7_SEEK'		, ''},;
				{'X7_ALIAS'		, ''},;
				{'X7_ORDEM'		, 0},;
				{'X7_CHAVE'		, ''},;
				{'X7_CONDIC'	, ""},; 
				{'X7_PROPRI'	, 'S'}; 
				})				

AAdd(aRetSX7, {	{'X7_CAMPO'		, 'AD8_NROPOR'},;
				{'X7_SEQUENC'	, '001'},;
				{'X7_REGRA'		, 'Posicione("AD1",1,xFilial("AD1")+M->AD8_NROPOR,"AD1->AD1_PROSPE")'},;
				{'X7_CDOMIN'	, 'AD8_PROSPE'},;
				{'X7_TIPO'		, 'P'},;
				{'X7_SEEK'		, ''},;
				{'X7_ALIAS'		, ''},;
				{'X7_ORDEM'		, 0},;
				{'X7_CHAVE'		, ''},;
				{'X7_CONDIC'	, ""},; 
				{'X7_PROPRI'	, 'S'}; 
				})	

AAdd(aRetSX7, {	{'X7_CAMPO'		, 'AD8_NROPOR'},;
				{'X7_SEQUENC'	, '001'},;
				{'X7_REGRA'		, 'Posicione("AD1",1,xFilial("AD1")+M->AD8_NROPOR,"AD1->AD1_LOJPRO")'	},;
				{'X7_CDOMIN'	, 'AD8_LOJPRO'},;
				{'X7_TIPO'		, 'P'},;
				{'X7_SEEK'		, ''},;
				{'X7_ALIAS'		, ''},;
				{'X7_ORDEM'		, 0},;
				{'X7_CHAVE'		, ''},;
				{'X7_CONDIC'	, ""},; 
				{'X7_PROPRI'	, 'S'}; 
				})
				
AAdd(aRetSX7, {	{'X7_CAMPO'		, 'AD8_NROPOR'},;
				{'X7_SEQUENC'	, '001'},;
				{'X7_REGRA'		, 'Posicione("AD1",1,xFilial("AD1")+M->AD8_NROPOR,"AD1->AD1_CODCLI")'	},;
				{'X7_CDOMIN'	, 'AD8_CODCLI'},;
				{'X7_TIPO'		, 'P'},;
				{'X7_SEEK'		, ''},;
				{'X7_ALIAS'		, ''},;
				{'X7_ORDEM'		, 0},;
				{'X7_CHAVE'		, ''},;
				{'X7_CONDIC'	, ""},; 
				{'X7_PROPRI'	, 'S'}; 
				})

AAdd(aRetSX7, {	{'X7_CAMPO'		, 'AD8_NROPOR'},;
				{'X7_SEQUENC'	, '001'},;
				{'X7_REGRA'		, 'Posicione("AD1",1,xFilial("AD1")+M->AD8_NROPOR,"AD1->AD1_LOJCLI")'	},;
				{'X7_CDOMIN'	, 'AD8_LOJCLI'},;
				{'X7_TIPO'		, 'P'},;
				{'X7_SEEK'		, ''},;
				{'X7_ALIAS'		, ''},;
				{'X7_ORDEM'		, 0},;
				{'X7_CHAVE'		, ''},;
				{'X7_CONDIC'	, ""},; 
				{'X7_PROPRI'	, 'S'}; 
				})	

AAdd(aRetSX7, {	{'X7_CAMPO'		, 'AD2_VEND'},;
				{'X7_SEQUENC'	, '002'},;
				{'X7_REGRA'		, 'Ft300Cargo(M->AD2_VEND)'},;
				{'X7_CDOMIN'	, 'AD2_CARGO'},;
				{'X7_TIPO'		, 'P'},;
				{'X7_SEEK'		, ''},;
				{'X7_ALIAS'		, ''},;
				{'X7_ORDEM'		, 0},;
				{'X7_CHAVE'		, ''},;
				{'X7_CONDIC'	, ""},; 
				{'X7_PROPRI'	, 'S'}; 
				})
				
AAdd(aRetSX7, {	{'X7_CAMPO'		, 'AD7_HORA1'},;
				{'X7_SEQUENC'	, '001'},;
				{'X7_REGRA'		, 'Ft320SomHr(M->AD7_HORA1)'},;
				{'X7_CDOMIN'	, 'AD7_HORA2'},;
				{'X7_TIPO'		, 'P'},;
				{'X7_SEEK'		, ''},;
				{'X7_ALIAS'		, ''},;
				{'X7_ORDEM'		, 0},;
				{'X7_CHAVE'		, ''},;
				{'X7_CONDIC'	, ""},; 
				{'X7_PROPRI'	, 'S'}; 
				})
				
AAdd(aRetSX7, {	{'X7_CAMPO'		, 'AD8_DTINI'},;
				{'X7_SEQUENC'	, '001'},;
				{'X7_REGRA'		, 'M->AD8_DTINI'},;
				{'X7_CDOMIN'	, 'AD8_DTFIM'},;
				{'X7_TIPO'		, 'P'},;
				{'X7_SEEK'		, ''},;
				{'X7_ALIAS'		, ''},;
				{'X7_ORDEM'		, 0},;
				{'X7_CHAVE'		, ''},;
				{'X7_CONDIC'	, ""},; 
				{'X7_PROPRI'	, 'S'}; 
				})			

AAdd(aRetSX7, {	{'X7_CAMPO'		, 'AD8_NROPOR'},;
				{'X7_SEQUENC'	, '001'},;
				{'X7_REGRA'		, 'Posicione("AD1",1,xFilial("AD1")+M->AD8_NROPOR,"AD1->AD1_PROSPE")'},;
				{'X7_CDOMIN'	, 'AD8_PROSPE'},;
				{'X7_TIPO'		, 'P'},;
				{'X7_SEEK'		, ''},;
				{'X7_ALIAS'		, ''},;
				{'X7_ORDEM'		, 0},;
				{'X7_CHAVE'		, ''},;
				{'X7_CONDIC'	, ""},; 
				{'X7_PROPRI'	, 'S'}; 
				})			
				
AAdd(aRetSX7, {	{'X7_CAMPO'		, 'AD8_NROPOR'},;
				{'X7_SEQUENC'	, '001'},;
				{'X7_REGRA'		, 'Posicione("AD1",1,xFilial("AD1")+M->AD8_NROPOR,"AD1->AD1_LOJPRO")'},;
				{'X7_CDOMIN'	, 'AD8_LOJPRO'},;
				{'X7_TIPO'		, 'P'},;
				{'X7_SEEK'		, ''},;
				{'X7_ALIAS'		, ''},;
				{'X7_ORDEM'		, 0},;
				{'X7_CHAVE'		, ''},;
				{'X7_CONDIC'	, ""},; 
				{'X7_PROPRI'	, 'S'}; 
				})
				
AAdd(aRetSX7, {	{'X7_CAMPO'		, 'AD8_NROPOR'},;
				{'X7_SEQUENC'	, '001'},;
				{'X7_REGRA'		, 'Posicione("AD1",1,xFilial("AD1")+M->AD8_NROPOR,"AD1->AD1_CODCLI")'},;
				{'X7_CDOMIN'	, 'AD8_CODCLI'},;
				{'X7_TIPO'		, 'P'},;
				{'X7_SEEK'		, ''},;
				{'X7_ALIAS'		, ''},;
				{'X7_ORDEM'		, 0},;
				{'X7_CHAVE'		, ''},;
				{'X7_CONDIC'	, ""},; 
				{'X7_PROPRI'	, 'S'}; 
				})

AAdd(aRetSX7, {	{'X7_CAMPO'		, 'AD8_NROPOR'},;
				{'X7_SEQUENC'	, '001'},;
				{'X7_REGRA'		, 'Posicione("AD1",1,xFilial("AD1")+M->AD8_NROPOR,"AD1->AD1_LOJCLI")'},;
				{'X7_CDOMIN'	, 'AD8_LOJCLI'},;
				{'X7_TIPO'		, 'P'},;
				{'X7_SEEK'		, 'N'},;
				{'X7_ALIAS'		, ''},;
				{'X7_ORDEM'		, 0},;
				{'X7_CHAVE'		, ''},;
				{'X7_CONDIC'	, ""},; 
				{'X7_PROPRI'	, 'S'}; 
				})	

AAdd(aRetSX7, {	{'X7_CAMPO'		, 'ACG_TITULO'},;
				{'X7_SEQUENC'	, '001'},;
				{'X7_REGRA'		, 'SE1->E1_DESCJUR'},;
				{'X7_CDOMIN'	, 'ACG_DESCJU'},;
				{'X7_TIPO'		, 'P'},;
				{'X7_SEEK'		, 'N'},;
				{'X7_ALIAS'		, ''},;
				{'X7_ORDEM'		, 0},;
				{'X7_CHAVE'		, ''},;
				{'X7_CONDIC'	, ""},; 
				{'X7_PROPRI'	, 'S'}; 
				})

AAdd(aRetSX7, {	{'X7_CAMPO'		, 'ADW_PROCES'},;
				{'X7_SEQUENC'	, '001'},;
				{'X7_REGRA'		, "POSICIONE('SX5',1,xFilial('SX5')+'I5'+M->ADW_PROCES,'X5DESCRI()')"},;
				{'X7_CDOMIN'	, 'ADW_DESCEV'},;
				{'X7_TIPO'		, 'P'},;
				{'X7_SEEK'		, 'N'},;
				{'X7_ALIAS'		, ''},;
				{'X7_ORDEM'		, 0},;
				{'X7_CHAVE'		, ''},;
				{'X7_CONDIC'	, ""},; 
				{'X7_PROPRI'	, 'S'}; 
				})
				
AAdd(aRetSX7, {	{'X7_CAMPO'		, 'ADE_CODCON'},;
				{'X7_SEQUENC'	, '001'},;
				{'X7_REGRA'		, "POSICIONE('SU5',1,XFILIAL('SU5')+M->ADE_CODCONT, 'U5_CONTAT')"},;
				{'X7_CDOMIN'	, 'ADE_NMCONT'},;
				{'X7_TIPO'		, 'P'},;
				{'X7_SEEK'		, 'N'},;
				{'X7_ALIAS'		, ''},;
				{'X7_ORDEM'		, 0},;
				{'X7_CHAVE'		, ''},;
				{'X7_CONDIC'	, ""},; 
				{'X7_PROPRI'	, 'S'}; 
				})
			
AAdd(aRetSX7, {	{'X7_CAMPO'		, 'ADE_CODCON'},;
				{'X7_SEQUENC'	, '002'},;
				{'X7_REGRA'		, "TMK510FILL()"},;
				{'X7_CDOMIN'	, 'ADE_EMAIL'},;
				{'X7_TIPO'		, 'P'},;
				{'X7_SEEK'		, 'N'},;
				{'X7_ALIAS'		, ''},;
				{'X7_ORDEM'		, 0},;
				{'X7_CHAVE'		, ''},;
				{'X7_CONDIC'	, ""},; 
				{'X7_PROPRI'	, 'S'}; 
				})
					
AAdd(aRetSX7, {	{'X7_CAMPO'		, 'ADE_TECNIC'},;
				{'X7_SEQUENC'	, '001'},;
				{'X7_REGRA'		, "POSICIONE('AA1',1,XFILIAL('AA1')+M->ADE_TECNIC,'AA1_NOMTEC')"},;
				{'X7_CDOMIN'	, 'ADE_NMTEC'},;
				{'X7_TIPO'		, 'P'},;
				{'X7_SEEK'		, 'N'},;
				{'X7_ALIAS'		, ''},;
				{'X7_ORDEM'		, 0},;
				{'X7_CHAVE'		, ''},;
				{'X7_CONDIC'	, ""},; 
				{'X7_PROPRI'	, 'S'}; 
				})			
			
AAdd(aRetSX7, {	{'X7_CAMPO'		, 'ADE_OPERAD'},;
				{'X7_SEQUENC'	, '001'},;
				{'X7_REGRA'		, "POSICIONE('SU7',1,XFILIAL('SU7')+M->ADE_OPERAD, 'U7_NOME')"},;
				{'X7_CDOMIN'	, 'ADE_NMOPER'},;
				{'X7_TIPO'		, 'P'},;
				{'X7_SEEK'		, 'N'},;
				{'X7_ALIAS'		, ''},;
				{'X7_ORDEM'		, 0},;
				{'X7_CHAVE'		, ''},;
				{'X7_CONDIC'	, ""},; 
				{'X7_PROPRI'	, 'S'}; 
				})			

AAdd(aRetSX7, {	{'X7_CAMPO'		, 'ADE_MIDIA'},;
				{'X7_SEQUENC'	, '001'},;
				{'X7_REGRA'		, "POSICIONE('SUH',1,XFILIAL('SUH')+M->ADE_MIDIA, 'UH_DESC')"},;
				{'X7_CDOMIN'	, 'ADE_NMMIDI'},;
				{'X7_TIPO'		, 'P'},;
				{'X7_SEEK'		, 'N'},;
				{'X7_ALIAS'		, ''},;
				{'X7_ORDEM'		, 0},;
				{'X7_CHAVE'		, ''},;
				{'X7_CONDIC'	, ""},; 
				{'X7_PROPRI'	, 'S'}; 
				})			
	 
AAdd(aRetSX7, {	{'X7_CAMPO'		, 'ADE_CODSB1'},;
				{'X7_SEQUENC'	, '001'},;
				{'X7_REGRA'		, "POSICIONE('SB1',1,XFILIAL('SB1') +M->ADE_CODSB1, 'B1_DESC')"},;
				{'X7_CDOMIN'	, 'ADE_NMPROD'},;
				{'X7_TIPO'		, 'P'},;
				{'X7_SEEK'		, 'N'},;
				{'X7_ALIAS'		, ''},;
				{'X7_ORDEM'		, 0},;
				{'X7_CHAVE'		, ''},;
				{'X7_CONDIC'	, ""},; 
				{'X7_PROPRI'	, 'S'}; 
				})			
						
AAdd(aRetSX7, {	{'X7_CAMPO'		, 'ADE_ENTIDAD'},;
				{'X7_SEQUENC'	, '001'},;
				{'X7_REGRA'		, "POSICIONE('SX2',1,M->ADE_ENTIDAD,'X2NOME()')"},;
				{'X7_CDOMIN'	, 'ADE_NMENT'},;
				{'X7_TIPO'		, 'P'},;
				{'X7_SEEK'		, 'N'},;
				{'X7_ALIAS'		, ''},;
				{'X7_ORDEM'		, 0},;
				{'X7_CHAVE'		, ''},;
				{'X7_CONDIC'	, ""},; 
				{'X7_PROPRI'	, 'S'}; 
				})

AAdd(aRetSX7, {	{'X7_CAMPO'		, 'ADE_CODCAM'},;
				{'X7_SEQUENC'	, '001'},;
				{'X7_REGRA'		, "POSICIONE('SUO',1,XFILIAL('SUO') + M->ADE_CODCAM, 'UO_DESC')"},;
				{'X7_CDOMIN'	, 'ADE_DSCCAM'},;
				{'X7_TIPO'		, 'P'},;
				{'X7_SEEK'		, 'N'},;
				{'X7_ALIAS'		, ''},;
				{'X7_ORDEM'		, 0},;
				{'X7_CHAVE'		, ''},;
				{'X7_CONDIC'	, ""},; 
				{'X7_PROPRI'	, 'S'}; 
				})			
		
AAdd(aRetSX7, {	{'X7_CAMPO'		, 'KK_CODSKQ'},;
				{'X7_SEQUENC'	, '001'},;
				{'X7_REGRA'		, "POSICIONE('SX5',1,xFilial('SX5')+'T1'+M->KK_CODSKQ,'X5DESCRI()')"},;
				{'X7_CDOMIN'	, 'KK_NMSKQ'},;
				{'X7_TIPO'		, 'P'},;
				{'X7_SEEK'		, 'N'},;
				{'X7_ALIAS'		, ''},;
				{'X7_ORDEM'		, 0},;
				{'X7_CHAVE'		, ''},;
				{'X7_CONDIC'	, ""},; 
				{'X7_PROPRI'	, 'S'}; 
				})			
					
AAdd(aRetSX7, {	{'X7_CAMPO'		, 'ADE_ASSUNT'},;
				{'X7_SEQUENC'	, '001'},;
				{'X7_REGRA'		, "POSICIONE('SX5',1,xFilial('SX5')+'T1'+ M->ADE_ASSUNT,'X5DESCRI()')"},;
				{'X7_CDOMIN'	, 'ADE_DESCAS'},;
				{'X7_TIPO'		, 'P'},;
				{'X7_SEEK'		, 'N'},;
				{'X7_ALIAS'		, ''},;
				{'X7_ORDEM'		, 0},;
				{'X7_CHAVE'		, ''},;
				{'X7_CONDIC'	, ""},; 
				{'X7_PROPRI'	, 'S'}; 
				})			

AAdd(aRetSX7, {	{'X7_CAMPO'		, 'ADE_CHAVE'},;
				{'X7_SEQUENC'	, '001'},;
				{'X7_REGRA'		, "TKENTIDADE(M->ADE_ENTIDA,M->ADE_CHAVE,1)"},;
				{'X7_CDOMIN'	, 'ADE_DESCCH'},;
				{'X7_TIPO'		, 'P'},;
				{'X7_SEEK'		, 'N'},;
				{'X7_ALIAS'		, ''},;
				{'X7_ORDEM'		, 0},;
				{'X7_CHAVE'		, ''},;
				{'X7_CONDIC'	, ""},; 
				{'X7_PROPRI'	, 'S'}; 
				})			
			
AAdd(aRetSX7, {	{'X7_CAMPO'		, 'ADE_CODCAU'},;
				{'X7_SEQUENC'	, '001'},;
				{'X7_REGRA'		, "M->ADE_NCAUSA := QI0->QI0_DESC"},;
				{'X7_CDOMIN'	, 'ADE_NCAUSA'},;
				{'X7_TIPO'		, 'P'},;
				{'X7_SEEK'		, 'N'},;
				{'X7_ALIAS'		, ''},;
				{'X7_ORDEM'		, 0},;
				{'X7_CHAVE'		, ''},;
				{'X7_CONDIC'	, ""},; 
				{'X7_PROPRI'	, 'S'}; 
				})	
			
AAdd(aRetSX7, {	{'X7_CAMPO'		, 'ADE_CODEFE'},;
				{'X7_SEQUENC'	, '001'},;
				{'X7_REGRA'		, "M->ADE_NEFEIT := QI0->QI0_DESC"},;
				{'X7_CDOMIN'	, 'ADE_NEFEIT'},;
				{'X7_TIPO'		, 'P'},;
				{'X7_SEEK'		, 'S'},;
				{'X7_ALIAS'		, 'QI0'},;
				{'X7_ORDEM'		, 1},;
				{'X7_CHAVE'		, "xFilial('QI0') + '2'+ M->ADE_CODEFE"},;
				{'X7_CONDIC'	, ""},; 
				{'X7_PROPRI'	, 'S'}; 
				})
			
AAdd(aRetSX7, {	{'X7_CAMPO'		, 'ADE_CODORI'},;
				{'X7_SEQUENC'	, '001'},;
				{'X7_REGRA'		, "M->ADE_NORIGE := QI0->QI0_DESC"},;
				{'X7_CDOMIN'	, 'ADE_NORIGE'},;
				{'X7_TIPO'		, 'P'},;
				{'X7_SEEK'		, 'S'},;
				{'X7_ALIAS'		, 'QI0'},;
				{'X7_ORDEM'		, 1},;
				{'X7_CHAVE'		, "xFilial('QI0') + '3'+ M->ADE_CODORI"},;
				{'X7_CONDIC'	, ""},; 
				{'X7_PROPRI'	, 'S'}; 
				})
			
AAdd(aRetSX7, {	{'X7_CAMPO'		, 'ADE_CODCAT'},;
				{'X7_SEQUENC'	, '001'},;
				{'X7_REGRA'		, "M->ADE_NCATEG := QI0->QI0_DESC"},;
				{'X7_CDOMIN'	, 'ADE_NCATEG'},;
				{'X7_TIPO'		, 'P'},;
				{'X7_SEEK'		, 'S'},;
				{'X7_ALIAS'		, 'QI0'},;
				{'X7_ORDEM'		, 1},;
				{'X7_CHAVE'		, "xFilial('QI0') + '4'+ M->ADE_CODCAT"},;
				{'X7_CONDIC'	, ""},; 
				{'X7_PROPRI'	, 'S'}; 
				}) 
			
AAdd(aRetSX7, {	{'X7_CAMPO'		, 'ADW_PROCES'},;
				{'X7_SEQUENC'	, '001'},;
				{'X7_REGRA'		, "POSICIONE('SX5',1,xFilial('SX5')+'I5'+M->ADW_PROCES,'X5DESCRI()')"},;
				{'X7_CDOMIN'	, 'ADW_DESCEV'},;
				{'X7_TIPO'		, 'P'},;
				{'X7_SEEK'		, 'N'},;
				{'X7_ALIAS'		, ''},;
				{'X7_ORDEM'		, 0},;
				{'X7_CHAVE'		, ""},;
				{'X7_CONDIC'	, ""},; 
				{'X7_PROPRI'	, 'S'}; 
				})																
						
AAdd(aRetSX7, {	{'X7_CAMPO'		, 'ADF_CODSU9'},;
				{'X7_SEQUENC'	, '001'},;
				{'X7_REGRA'		, "POSICIONE('SU9', 2, xFilial('SU9')+M->ADF_CODSU9,'U9_DESC')"},;
				{'X7_CDOMIN'	, 'ADF_NMSU9'},;
				{'X7_TIPO'		, 'P'},;
				{'X7_SEEK'		, 'N'},;
				{'X7_ALIAS'		, ''},;
				{'X7_ORDEM'		, 0},;
				{'X7_CHAVE'		, ""},;
				{'X7_CONDIC'	, ""},; 
				{'X7_PROPRI'	, 'S'}; 
				})
			
AAdd(aRetSX7, {	{'X7_CAMPO'		, 'ADF_CODSUQ'},;
				{'X7_SEQUENC'	, '001'},;
				{'X7_REGRA'		, "POSICIONE('SUQ', 1, xFilial('SUQ')+M->ADF_CODSUQ,'UQ_DESC')"},;
				{'X7_CDOMIN'	, 'ADF_NMSUQ'},;
				{'X7_TIPO'		, 'P'},;
				{'X7_SEEK'		, 'N'},;
				{'X7_ALIAS'		, ''},;
				{'X7_ORDEM'		, 0},;
				{'X7_CHAVE'		, ""},;
				{'X7_CONDIC'	, ""},; 
				{'X7_PROPRI'	, 'S'}; 
				})		
			
AAdd(aRetSX7, {	{'X7_CAMPO'		, 'ADF_CODSU7'},;
				{'X7_SEQUENC'	, '001'},;
				{'X7_REGRA'		, "POSICIONE('SU7',1,XFILIAL('SU7')+M->ADF_CODSU7, 'U7_NOME')"},;
				{'X7_CDOMIN'	, 'ADF_NMSU7'},;
				{'X7_TIPO'		, 'P'},;
				{'X7_SEEK'		, 'N'},;
				{'X7_ALIAS'		, ''},;
				{'X7_ORDEM'		, 0},;
				{'X7_CHAVE'		, ""},;
				{'X7_CONDIC'	, ""},; 
				{'X7_PROPRI'	, 'S'}; 
				})				
			
AAdd(aRetSX7, {	{'X7_CAMPO'		, 'ADF_CODSU0'},;
				{'X7_SEQUENC'	, '001'},;
				{'X7_REGRA'		, "POSICIONE('SU0',1,xFilial('SU0')+M->ADF_CODSU0,'U0_NOME')"},;
				{'X7_CDOMIN'	, 'ADF_NMGRUP'},;
				{'X7_TIPO'		, 'P'},;
				{'X7_SEEK'		, 'N'},;
				{'X7_ALIAS'		, ''},;
				{'X7_ORDEM'		, 0},;
				{'X7_CHAVE'		, ""},;
				{'X7_CONDIC'	, ""},; 
				{'X7_PROPRI'	, 'S'}; 
				}) 
			
AAdd(aRetSX7, {	{'X7_CAMPO'		, 'U0_CODSKA'},;
				{'X7_SEQUENC'	, '001'},;
				{'X7_REGRA'		, "POSICIONE('SKA',1,xFilial('SKA')+M->U0_CODSKA,'KA_NOME')"},;
				{'X7_CDOMIN'	, 'U0_DESCSKA'},;
				{'X7_TIPO'		, 'P'},;
				{'X7_SEEK'		, 'N'},;
				{'X7_ALIAS'		, ''},;
				{'X7_ORDEM'		, 0},;
				{'X7_CHAVE'		, ""},;
				{'X7_CONDIC'	, ""},; 
				{'X7_PROPRI'	, 'S'}; 
				}) 						
			
AAdd(aRetSX7, {	{'X7_CAMPO'		, 'UJ_ENTIDA'},;
				{'X7_SEQUENC'	, '001'},;
				{'X7_REGRA'		, "POSICIONE('SX2',1,M->UJ_ENTIDA,'X2_NOME')"},;
				{'X7_CDOMIN'	, 'UJ_DESCRI'},;
				{'X7_TIPO'		, 'P'},;
				{'X7_SEEK'		, 'N'},;
				{'X7_ALIAS'		, ''},;
				{'X7_ORDEM'		, 0},;
				{'X7_CHAVE'		, ""},;
				{'X7_CONDIC'	, ""},; 
				{'X7_PROPRI'	, 'S'}; 
				}) 								

AAdd(aRetSX7, {	{'X7_CAMPO'		, 'K7_NOMEENT'},;
				{'X7_SEQUENC'	, '001'},;
				{'X7_REGRA'		, "POSICIONE('SKX',1,XFILIAL('SKX')+M->K7_NOMEENT,'KX_PESO')"},;
				{'X7_CDOMIN'	, 'K7_PESO'},;
				{'X7_TIPO'		, 'P'},;
				{'X7_SEEK'		, 'N'},;
				{'X7_ALIAS'		, ''},;
				{'X7_ORDEM'		, 0},;
				{'X7_CHAVE'		, ""},;
				{'X7_CONDIC'	, ""},; 
				{'X7_PROPRI'	, 'S'}; 
				})					

AAdd(aRetSX7, {	{'X7_CAMPO'		, 'ADE_TIPO'},;
				{'X7_SEQUENC'	, '001'},;
				{'X7_REGRA'		, "POSICIONE('SUL',1,XFILIAL('SUL') + M->ADE_TIPO, 'UL_DESC')"},;
				{'X7_CDOMIN'	, 'ADE_NMTIPO'},;
				{'X7_TIPO'		, 'P'},;
				{'X7_SEEK'		, 'N'},;
				{'X7_ALIAS'		, ''},;
				{'X7_ORDEM'		, 0},;
				{'X7_CHAVE'		, ""},;
				{'X7_CONDIC'	, ""},; 
				{'X7_PROPRI'	, 'S'}; 
				})		
			
AAdd(aRetSX7, {	{'X7_CAMPO'		, 'UU_CODSU9'},;
				{'X7_SEQUENC'	, '001'},;
				{'X7_REGRA'		, "POSICIONE('SU9', 2, xFilial('SU9')+M->UU_CODSU9,'U9_DESC')"},;
				{'X7_CDOMIN'	, 'UU_NMSU9'},;
				{'X7_TIPO'		, 'P'},;
				{'X7_SEEK'		, 'N'},;
				{'X7_ALIAS'		, ''},;
				{'X7_ORDEM'		, 0},;
				{'X7_CHAVE'		, ""},;
				{'X7_CONDIC'	, ""},; 
				{'X7_PROPRI'	, 'S'}; 
				})			
			
AAdd(aRetSX7, {	{'X7_CAMPO'		, 'UU_CODSUQ'},;
				{'X7_SEQUENC'	, '001'},;
				{'X7_REGRA'		, "POSICIONE('SUQ', 1, xFilial('SUQ')+M->UU_CODSUQ,'UQ_DESC')"},;
				{'X7_CDOMIN'	, 'UU_NMSUQ'},;
				{'X7_TIPO'		, 'P'},;
				{'X7_SEEK'		, 'N'},;
				{'X7_ALIAS'		, ''},;
				{'X7_ORDEM'		, 0},;
				{'X7_CHAVE'		, ""},;
				{'X7_CONDIC'	, ""},; 
				{'X7_PROPRI'	, 'S'}; 
				})							

AAdd(aRetSX7, {	{'X7_CAMPO'		, 'KQ_CODQID'},;
				{'X7_SEQUENC'	, '001'},;
				{'X7_REGRA'		, "POSICIONE('QID', 1, xFilial('QID')+M->KQ_CODQID,'QID_DESCTP')"},;
				{'X7_CDOMIN'	, 'KQ_NMQID'},;
				{'X7_TIPO'		, 'P'},;
				{'X7_SEEK'		, 'N'},;
				{'X7_ALIAS'		, ''},;
				{'X7_ORDEM'		, 0},;
				{'X7_CHAVE'		, ""},;
				{'X7_CONDIC'	, ""},; 
				{'X7_PROPRI'	, 'S'}; 
				})	

AAdd(aRetSX7, {	{'X7_CAMPO'		, 'KQ_CODOCO'},;
				{'X7_SEQUENC'	, '001'},;
				{'X7_REGRA'		, "POSICIONE('SU9', 2, xFilial('SU9')+M->KQ_CODOCO,'U9_DESC')"},;
				{'X7_CDOMIN'	, 'KQ_NMOCO'},;
				{'X7_TIPO'		, 'P'},;
				{'X7_SEEK'		, 'N'},;
				{'X7_ALIAS'		, ''},;
				{'X7_ORDEM'		, 0},;
				{'X7_CHAVE'		, ""},;
				{'X7_CONDIC'	, ""},; 
				{'X7_PROPRI'	, 'S'}; 
				})			
													
AAdd(aRetSX7, {	{'X7_CAMPO'		, 'KQ_CODSUQ'},;
				{'X7_SEQUENC'	, '001'},;
				{'X7_REGRA'		, "POSICIONE('SUQ', 1, xFilial('SUQ')+M->KQ_CODSUQ,'UQ_DESC')"},;
				{'X7_CDOMIN'	, 'KQ_NMSUQ'},;
				{'X7_TIPO'		, 'P'},;
				{'X7_SEEK'		, 'N'},;
				{'X7_ALIAS'		, ''},;
				{'X7_ORDEM'		, 0},;
				{'X7_CHAVE'		, ""},;
				{'X7_CONDIC'	, ""},; 
				{'X7_PROPRI'	, 'S'}; 
				})
	
AAdd(aRetSX7, {	{'X7_CAMPO'		, 'ADE_GRUPO'},;
				{'X7_SEQUENC'	, '001'},;
				{'X7_REGRA'		, "POSICIONE('SU0',1,xFilial('SU0')+M->ADE_GRUPO,'U0_NOME')"},;
				{'X7_CDOMIN'	, 'KQ_NMSUQ'},;
				{'X7_TIPO'		, 'P'},;
				{'X7_SEEK'		, 'N'},;
				{'X7_ALIAS'		, ''},;
				{'X7_ORDEM'		, 0},;
				{'X7_CHAVE'		, ""},;
				{'X7_CONDIC'	, ""},; 
				{'X7_PROPRI'	, 'S'}; 
				})
			
			
Return(aRetSX7)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³   AtuSX6 ³ Autor ³ Vendas - CRM          ³Data  ³18/01/2009|±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de processamento da gravacao do SX6 - Indices        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Atualizacao SIGATMK                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AtuSX6()
Local aRetSX6 := {}


AAdd(aRetSX6, {	{'X6_FIL'		, '  '},;
				{'X6_VAR'		, 'MV_FATFORE'},;
				{'X6_TIPO'		, 'C'},;
				{'X6_DESCRIC'	, 'Dias previstos para termino das negociacoes.'},;
				{'X6_DSCSPA'	, 'Dias previstos para termino das negociacoes.'},;
				{'X6_DSCENG'	, 'Dias previstos para termino das negociacoes.'},;
				{'X6_DESC1'		, '(FORECAST da Oportunidade de Vendas)'},;
				{'X6_DSCSPA1'	, '(FORECAST da Oportunidade de Vendas)'},;
				{'X6_DSCENG1'	, '(FORECAST da Oportunidade de Vendas)'},;
				{'X6_DESC2'		, ''},; 
				{'X6_DSCSPA2'	, ''},; 
				{'X6_DSCENG2'	, ''},; 
				{'X6_CONTEUD'	, '30|60|90'},; 
				{'X6_CONTSPA'	, '30|60|90'},; 
				{'X6_CONTENG'	, '30|60|90'},; 
				{'X6_PROPRI'	, 'S'},; 
				{'X6_PYME'		, 'S'}; 
			})

AAdd(aRetSX6, {	{'X6_FIL'		, '  '},;
				{'X6_VAR'		, 'MV_FATPROP'},;
				{'X6_TIPO'		, 'C'},;
				{'X6_DESCRIC'	, 'Define se cria Orcamento ou Proposta Comercial'},;
				{'X6_DSCSPA'	, 'Define se cria Orcamento ou Proposta Comercial'},;
				{'X6_DSCENG'	, 'Define se cria Orcamento ou Proposta Comercial'},;
				{'X6_DESC1'		, 'ao clicar no botao FORECAST na tela de'},;
				{'X6_DSCSPA1'	, 'ao clicar no botao FORECAST na tela de'},;
				{'X6_DSCENG1'	, 'ao clicar no botao FORECAST na tela de'},;
				{'X6_DESC2'		, 'Oportunidade (O=Orcamento,P=Proposta).'},; 
				{'X6_DSCSPA2'	, 'Oportunidade (O=Orcamento,P=Proposta).'},; 
				{'X6_DSCENG2'	, 'Oportunidade (O=Orcamento,P=Proposta).'},; 
				{'X6_CONTEUD'	, 'P'},; 
				{'X6_CONTSPA'	, 'P'},; 
				{'X6_CONTENG'	, 'P'},; 
				{'X6_PROPRI'	, 'S'},; 
				{'X6_PYME'		, 'S'}; 
			})


AAdd(aRetSX6, {	{'X6_FIL'		, '  '},;
				{'X6_VAR'		, 'MV_FILTIME'},;
				{'X6_TIPO'		, 'L'},;
				{'X6_DESCRIC'	, 'Filtra Time de Vendas nas Oportunidades'},;
				{'X6_DSCSPA'	, 'Filtra Time de Vendas nas Oportunidades'},;
				{'X6_DSCENG'	, 'Filtra Time de Vendas nas Oportunidades'},;
				{'X6_DESC1'		, ''},;
				{'X6_DSCSPA1'	, ''},;
				{'X6_DSCENG1'	, ''},;
				{'X6_DESC2'		, ''},; 
				{'X6_DSCSPA2'	, ''},; 
				{'X6_DSCENG2'	, ''},; 
				{'X6_CONTEUD'	, 'F'},; 
				{'X6_CONTSPA'	, 'F'},; 
				{'X6_CONTENG'	, 'F'},; 
				{'X6_PROPRI'	, 'S'},; 
				{'X6_PYME'		, 'S'}; 
			})


AAdd(aRetSX6, {	{'X6_FIL'		, '  '},;
				{'X6_VAR'		, 'MV_TMKCGC'},;
				{'X6_TIPO'		, 'C'},;
				{'X6_DESCRIC'	, 'Válida inclusão de Suspects/Prospects/Clientes por'},;
				{'X6_DSCSPA'	, 'Válida inclusão de Suspects/Prospects/Clientes por'},;
				{'X6_DSCENG'	, 'Válida inclusão de Suspects/Prospects/Clientes por'},;
				{'X6_DESC1'		, 'CNPJ Inteiro(1) ou Raiz do CNPJ (2)'},;
				{'X6_DSCSPA1'	, 'CNPJ Inteiro(1) ou Raiz do CNPJ (2)'},;
				{'X6_DSCENG1'	, 'CNPJ Inteiro(1) ou Raiz do CNPJ (2)'},;
				{'X6_DESC2'		, ''},; 
				{'X6_DSCSPA2'	, ''},; 
				{'X6_DSCENG2'	, ''},; 
				{'X6_CONTEUD'	, '1'},; 
				{'X6_CONTSPA'	, '1'},; 
				{'X6_CONTENG'	, '1'},; 
				{'X6_PROPRI'	, 'S'},; 
				{'X6_PYME'		, 'S'}; 
			})	

DbSelectarea("SX6")
DbSetOrder(1)
If !DbSeek(xFilial("SX6") + "MV_TKUSEJB")   
	AAdd(aRetSX6, {	{'X6_FIL'		, xFilial("SX6")},;
				{'X6_VAR'		, 'MV_TKUSEJB'},;
				{'X6_TIPO'		, 'L'},;
				{'X6_PROPRI'	, 'S'},; 
				{'X6_PYME'		, 'S'}; 
			})                          
Endif

AAdd(aRetSX6, {	{'X6_FIL'		, '  '},;
				{'X6_VAR'		, 'MV_TMKLIST'},;
				{'X6_TIPO'		, 'L'},;
				{'X6_DESCRIC'	, 'Determina não utilização de contatos ja presente'},;
				{'X6_DSCSPA'	, 'Determina não utilização de contatos ja presente'},;
				{'X6_DSCENG'	, 'Determina não utilização de contatos ja presente'},;
				{'X6_DESC1'		, 'em lista de cobrança ativa/ em andamento'},;
				{'X6_DSCSPA1'	, 'em lista de cobrança ativa/ em andamento'},;
				{'X6_DSCENG1'	, 'em lista de cobrança ativa/ em andamento'},;
				{'X6_DESC2'		, ''},; 
				{'X6_DSCSPA2'	, ''},; 
				{'X6_DSCENG2'	, ''},; 
				{'X6_CONTEUD'	, '.F.'},; 
				{'X6_CONTSPA'	, '.F.'},; 
				{'X6_CONTENG'	, '.F.'},; 
				{'X6_PROPRI'	, 'S'},; 
				{'X6_PYME'		, 'S'}; 
			})		
	
Return(aRetSX6)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³   AtuSXA ³ Autor ³ Vendas - CRM          ³Data  ³18/01/2009|±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de processamento da gravacao do SXB                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Atualizacao SIGATMK                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AtuSXA()
Local aRetSXA := {}

AAdd(aRetSXA, {	{'XA_ALIAS'		, 'SU0   '},;
				{'XA_ORDEM'		, '8'},;
				{'XA_DESCRIC'	, 'Teleatendimento'},;
				{'XA_DESCSPA'	, 'Teleatendimento'},;
				{'XA_DESCENG'	, 'Teleatendimento'},;
				{'XA_PROPRI'	, 'S'};
			})
			
Return(aRetSXA)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³   AtuSXB ³ Autor ³ Vendas - CRM          ³Data  ³18/01/2009|±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de processamento da gravacao do SXB                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Atualizacao SIGATMK                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AtuSXB()
Local aRetSXB := {}

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'ACV   '},;
				{'XB_TIPO'		, '1'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, 'DB'},;
				{'XB_DESCRI'	, 'Cat.x Grupo de Prod.'},;
				{'XB_DESCSPA'	, 'Cat.x Grupo de Prod.'},;
				{'XB_DESCENG'	, 'Cat.x Grupo de Prod.'},;
				{'XB_CONTEM'	, 'ACV'};
			})
			
AAdd(aRetSXB, {	{'XB_ALIAS'		, 'ACV   '},;
				{'XB_TIPO'		, '2'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, '01'},;
				{'XB_DESCRI'	, 'Categoria + Grupo +'},;
				{'XB_DESCSPA'	, 'Categoria + Grupo +'},;
				{'XB_DESCENG'	, 'Categoria + Grupo +'},;
				{'XB_CONTEM'	, ''};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'ACV   '},;
				{'XB_TIPO'		, '2'},;
				{'XB_SEQ'		, '02'},;
				{'XB_COLUNA'	, '02'},;
				{'XB_DESCRI'	, 'Grupo + Produto + Ca'},;
				{'XB_DESCSPA'	, 'Grupo + Produto + Ca'},;
				{'XB_DESCENG'	, 'Grupo + Produto + Ca'},;
				{'XB_CONTEM'	, ''};
			})			

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'ACV   '},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, '01'},;
				{'XB_DESCRI'	, 'Categoria'},;
				{'XB_DESCSPA'	, 'Categoria'},;
				{'XB_DESCENG'	, 'Categoria'},;
				{'XB_CONTEM'	, 'ACV_CATEGO'};
			})
			
AAdd(aRetSXB, {	{'XB_ALIAS'		, 'ACV   '},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, '02'},;
				{'XB_DESCRI'	, 'Grupo'},;
				{'XB_DESCSPA'	, 'Grupo'},;
				{'XB_DESCENG'	, 'Grupo'},;
				{'XB_CONTEM'	, 'ACV_GRUPO'};
			})
			
AAdd(aRetSXB, {	{'XB_ALIAS'		, 'ACV   '},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, '03'},;
				{'XB_DESCRI'	, 'Produto'},;
				{'XB_DESCSPA'	, 'Produto'},;
				{'XB_DESCENG'	, 'Produto'},;
				{'XB_CONTEM'	, 'ACV_CODPRO'};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'ACV   '},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '02'},;
				{'XB_COLUNA'	, '01'},;
				{'XB_DESCRI'	, 'Grupo'},;
				{'XB_DESCSPA'	, 'Grupo'},;
				{'XB_DESCENG'	, 'Grupo'},;
				{'XB_CONTEM'	, 'ACV_GRUPO'};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'ACV   '},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '02'},;
				{'XB_COLUNA'	, '02'},;
				{'XB_DESCRI'	, 'Produto'},;
				{'XB_DESCSPA'	, 'Produto'},;
				{'XB_DESCENG'	, 'Produto'},;
				{'XB_CONTEM'	, 'ACV_CODPRO'};
			})
			
AAdd(aRetSXB, {	{'XB_ALIAS'		, 'ACV   '},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '02'},;
				{'XB_COLUNA'	, '03'},;
				{'XB_DESCRI'	, 'Categoria'},;
				{'XB_DESCSPA'	, 'Categoria'},;
				{'XB_DESCENG'	, 'Categoria'},;
				{'XB_CONTEM'	, 'ACV_CATEGO'};
			})
			
AAdd(aRetSXB, {	{'XB_ALIAS'		, 'ACV   '},;
				{'XB_TIPO'		, '5'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, ''},;
				{'XB_DESCRI'	, ''},;
				{'XB_DESCSPA'	, ''},;
				{'XB_DESCENG'	, ''},;
				{'XB_CONTEM'	, 'ACV->ACV_CODPRO'};
			})
AAdd(aRetSXB, {	{'XB_ALIAS'		, 'ACV   '},;
				{'XB_TIPO'		, '6'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, ''},;
				{'XB_DESCRI'	, ''},;
				{'XB_DESCSPA'	, ''},;
				{'XB_DESCENG'	, ''},;
				{'XB_CONTEM'	, 'ACV->ACV_CATEGO == aCols[n,1]'};
			})
			
AAdd(aRetSXB, {	{'XB_ALIAS'		, 'CON   '},;
				{'XB_TIPO'		, '1'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, 'DB'},;
				{'XB_DESCRI'	, 'Contatos'},;
				{'XB_DESCSPA'	, 'Contatos'},;
				{'XB_DESCENG'	, 'Contatos'},;
				{'XB_CONTEM'	, 'AC8'};
			})
			
AAdd(aRetSXB, {	{'XB_ALIAS'		, 'CON   '},;
				{'XB_TIPO'		, '2'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, '01'},;
				{'XB_DESCRI'	, 'Contatos'},;
				{'XB_DESCSPA'	, 'Contatos'},;
				{'XB_DESCENG'	, 'Contatos'},;
				{'XB_CONTEM'	, ''};
			})
			
AAdd(aRetSXB, {	{'XB_ALIAS'		, 'CON   '},;
				{'XB_TIPO'		, '2'},;
				{'XB_SEQ'		, '02'},;
				{'XB_COLUNA'	, '02'},;
				{'XB_DESCRI'	, 'Nome'},;
				{'XB_DESCSPA'	, 'Nome'},;
				{'XB_DESCENG'	, 'Nome'},;
				{'XB_CONTEM'	, ''};
			})
			
AAdd(aRetSXB, {	{'XB_ALIAS'		, 'CON   '},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, '01'},;
				{'XB_DESCRI'	, 'Codigo'},;
				{'XB_DESCSPA'	, 'Codigo'},;
				{'XB_DESCENG'	, 'Codigo'},;
				{'XB_CONTEM'	, 'AC8->AC8_CODCON'};
			})
			
AAdd(aRetSXB, {	{'XB_ALIAS'		, 'CON   '},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, '02'},;
				{'XB_DESCRI'	, 'Nome'},;
				{'XB_DESCSPA'	, 'Nome'},;
				{'XB_DESCENG'	, 'Nome'},;
				{'XB_CONTEM'	, 'Posicione("SU5",1,xFilial("SU5")+AC8->AC8_CODCON,"SU5->U5_CONTAT")'};
			})
			
AAdd(aRetSXB, {	{'XB_ALIAS'		, 'CON   '},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '02'},;
				{'XB_COLUNA'	, '01'},;
				{'XB_DESCRI'	, 'Nome'},;
				{'XB_DESCSPA'	, 'Nome'},;
				{'XB_DESCENG'	, 'Nome'},;
				{'XB_CONTEM'	, 'Posicione("SU5",1,xFilial("SU5")+AC8->AC8_CODCON,"SU5->U5_CONTAT")'};
			})
			
AAdd(aRetSXB, {	{'XB_ALIAS'		, 'CON   '},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '02'},;
				{'XB_COLUNA'	, '02'},;
				{'XB_DESCRI'	, 'Codigo'},;
				{'XB_DESCSPA'	, 'Codigo'},;
				{'XB_DESCENG'	, 'Codigo'},;
				{'XB_CONTEM'	, 'AC8->AC8_CODCON'};
			})
			
AAdd(aRetSXB, {	{'XB_ALIAS'		, 'CON   '},;
				{'XB_TIPO'		, '5'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, ''},;
				{'XB_DESCRI'	, ''},;
				{'XB_DESCSPA'	, ''},;
				{'XB_DESCENG'	, ''},;
				{'XB_CONTEM'	, 'AC8->AC8_CODCON'};
			})
			
AAdd(aRetSXB, {	{'XB_ALIAS'		, 'CON   '},;
				{'XB_TIPO'		, '6'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, '01'},;
				{'XB_DESCRI'	, ''},;
				{'XB_DESCSPA'	, ''},;
				{'XB_DESCENG'	, ''},;
				{'XB_CONTEM'	, 'AC8->AC8_FILIAL == xFilial("AC8") .AND. AC8->AC8_ENTIDA == IIF(!Empty(M->AD1_CODCLI),"SA1","SUS") .AND. Rtrim(AC8->AC8_CODENT) == IIF(!Empty(M->AD1_CODCLI),M->AD1_CODCLI+M->AD1_LOJCLI,M->AD1_PROSPE+M->AD1_LOJPRO)'};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK004'},;
				{'XB_TIPO'		, '1'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, 'RE'},;
				{'XB_DESCRI'	, 'Selecao de Equipes'},;
				{'XB_DESCSPA'	, 'Selecao de Equipes'},;
				{'XB_DESCENG'	, 'Selecao de Equipes'},;
				{'XB_CONTEM'	, 'SU0'};
			})			

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK004'},;
				{'XB_TIPO'		, '2'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, '01'},;
				{'XB_DESCRI'	, ''},;
				{'XB_DESCSPA'	, ''},;
				{'XB_DESCENG'	, ''},;
				{'XB_CONTEM'	, 'Tk510I()'};
			})			
		
AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK004'},;
				{'XB_TIPO'		, '5'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, ''},;
				{'XB_DESCRI'	, ''},;
				{'XB_DESCSPA'	, ''},;
				{'XB_DESCENG'	, ''},;
				{'XB_CONTEM'	, ''};
			})	

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK006'},;
				{'XB_TIPO'		, '1'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, 'DB'},;
				{'XB_DESCRI'	, 'Campanhas'},;
				{'XB_DESCSPA'	, 'Campanhas'},;
				{'XB_DESCENG'	, 'Campanhas'},;
				{'XB_CONTEM'	, 'SUO'};
			})
			
AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK006'},;
				{'XB_TIPO'		, '2'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, '01'},;
				{'XB_DESCRI'	, 'Codigo'},;
				{'XB_DESCSPA'	, 'Codigo'},;
				{'XB_DESCENG'	, 'Codigo'},;
				{'XB_CONTEM'	, ''};
			})
			
AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK006'},;
				{'XB_TIPO'		, '2'},;
				{'XB_SEQ'		, '02'},;
				{'XB_COLUNA'	, '03'},;
				{'XB_DESCRI'	, 'Descrição'},;
				{'XB_DESCSPA'	, 'Descrição'},;
				{'XB_DESCENG'	, 'Descrição'},;
				{'XB_CONTEM'	, ''};
			})
AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK006'},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, '01'},;
				{'XB_DESCRI'	, 'Codigo'},;
				{'XB_DESCSPA'	, 'Codigo'},;
				{'XB_DESCENG'	, 'Codigo'},;
				{'XB_CONTEM'	, 'UO_CODCAMP'};
			})
			
AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK006'},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, '02'},;
				{'XB_DESCRI'	, 'Descrição'},;
				{'XB_DESCSPA'	, 'Descrição'},;
				{'XB_DESCENG'	, 'Descrição'},;
				{'XB_CONTEM'	, 'UO_DESC'};
			})
			
AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK006'},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '02'},;
				{'XB_COLUNA'	, '01'},;
				{'XB_DESCRI'	, 'Codigo'},;
				{'XB_DESCSPA'	, 'Codigo'},;
				{'XB_DESCENG'	, 'Codigo'},;
				{'XB_CONTEM'	, 'UO_CODCAMP'};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK006'},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '02'},;
				{'XB_COLUNA'	, '02'},;
				{'XB_DESCRI'	, 'Descrição'},;
				{'XB_DESCSPA'	, 'Descrição'},;
				{'XB_DESCENG'	, 'Descrição'},;
				{'XB_CONTEM'	, 'UO_DESC'};
			})			

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK006'},;
				{'XB_TIPO'		, '5'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, ''},;
				{'XB_DESCRI'	, ''},;
				{'XB_DESCSPA'	, ''},;
				{'XB_DESCENG'	, ''},;
				{'XB_CONTEM'	, 'SUO->UO_CODCAMP'};
			})			

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK006'},;
				{'XB_TIPO'		, '6'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, ''},;
				{'XB_DESCRI'	, ''},;
				{'XB_DESCSPA'	, ''},;
				{'XB_DESCENG'	, ''},;
				{'XB_CONTEM'	, 'Tk510JFilter(1)'};
			})			

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK007'},;
				{'XB_TIPO'		, '1'},;
				{'XB_SEQ'		, 'DB'},;
				{'XB_COLUNA'	, 'Produto'},;
				{'XB_DESCRI'	, 'Produto'},;
				{'XB_DESCSPA'	, 'Produto'},;
				{'XB_DESCENG'	, ''},;
				{'XB_CONTEM'	, 'SB1'};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK007'},;
				{'XB_TIPO'		, '2'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, '01'},;
				{'XB_DESCRI'	, 'Codigo'},;
				{'XB_DESCSPA'	, 'Codigo'},;
				{'XB_DESCENG'	, 'Codigo'},;
				{'XB_CONTEM'	, ''};
			})			

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK007'},;
				{'XB_TIPO'		, '2'},;
				{'XB_SEQ'		, '02'},;
				{'XB_COLUNA'	, '03'},;
				{'XB_DESCRI'	, 'Descrição'},;
				{'XB_DESCSPA'	, 'Descrição'},;
				{'XB_DESCENG'	, 'Descrição'},;
				{'XB_CONTEM'	, ''};
			})			

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK007'},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, '01'},;
				{'XB_DESCRI'	, 'Codigo'},;
				{'XB_DESCSPA'	, 'Codigo'},;
				{'XB_DESCENG'	, 'Codigo'},;
				{'XB_CONTEM'	, 'B1_COD'};
			})			

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK007'},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '02'},;
				{'XB_COLUNA'	, '01'},;
				{'XB_DESCRI'	, 'Codigo'},;
				{'XB_DESCSPA'	, 'Codigo'},;
				{'XB_DESCENG'	, 'Codigo'},;
				{'XB_CONTEM'	, 'B1_COD'};
			})			

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK007'},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '02'},;
				{'XB_COLUNA'	, '02'},;
				{'XB_DESCRI'	, 'Descrição'},;
				{'XB_DESCSPA'	, 'Descrição'},;
				{'XB_DESCENG'	, 'Descrição'},;
				{'XB_CONTEM'	, 'B1_DESC'};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK007'},;
				{'XB_TIPO'		, '5'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, ''},;
				{'XB_DESCRI'	, ''},;
				{'XB_DESCSPA'	, ''},;
				{'XB_DESCENG'	, ''},;
				{'XB_CONTEM'	, 'SB1->B1_COD'};
			})			

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK007'},;
				{'XB_TIPO'		, '6'},;
				{'XB_SEQ'		, ''},;
				{'XB_COLUNA'	, ''},;
				{'XB_DESCRI'	, ''},;
				{'XB_DESCSPA'	, ''},;
				{'XB_DESCENG'	, ''},;
				{'XB_CONTEM'	, 'Tk510JFilter(2)'};
			})	

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK008'},;
				{'XB_TIPO'		, '1'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, 'DB'},;
				{'XB_DESCRI'	, 'Tabela - Categoria'},;
				{'XB_DESCSPA'	, 'Tabela - Categoria'},;
				{'XB_DESCENG'	, 'Tabela - Categoria'},;
				{'XB_CONTEM'	, 'QI0'};
			})	
			
AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK008'},;
				{'XB_TIPO'		, '2'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, '01'},;
				{'XB_DESCRI'	, 'Codigo'},;
				{'XB_DESCSPA'	, 'Codigo'},;
				{'XB_DESCENG'	, 'Codigo'},;
				{'XB_CONTEM'	, ''};
			})
			
AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK008'},;
				{'XB_TIPO'		, '2'},;
				{'XB_SEQ'		, '02'},;
				{'XB_COLUNA'	, '03'},;
				{'XB_DESCRI'	, 'Descrição'},;
				{'XB_DESCSPA'	, 'Descrição'},;
				{'XB_DESCENG'	, 'Descrição'},;
				{'XB_CONTEM'	, ''};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK008'},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, '01'},;
				{'XB_DESCRI'	, 'Codigo'},;
				{'XB_DESCSPA'	, 'Codigo'},;
				{'XB_DESCENG'	, 'Codigo'},;
				{'XB_CONTEM'	, 'QI0->QI0_CODIGO'};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK008'},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, '02'},;
				{'XB_DESCRI'	, 'Descrição'},;
				{'XB_DESCSPA'	, 'Descrição'},;
				{'XB_DESCENG'	, 'Descrição'},;
				{'XB_CONTEM'	, 'QI0->QI0_DESC'};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK008'},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '02'},;
				{'XB_COLUNA'	, '01'},;
				{'XB_DESCRI'	, 'Codigo'},;
				{'XB_DESCSPA'	, 'Codigo'},;
				{'XB_DESCENG'	, 'Codigo'},;
				{'XB_CONTEM'	, 'QI0->QI0_CODIGO'};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK008'},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '02'},;
				{'XB_COLUNA'	, '02'},;
				{'XB_DESCRI'	, 'Descrição'},;
				{'XB_DESCSPA'	, 'Descrição'},;
				{'XB_DESCENG'	, 'Descrição'},;
				{'XB_CONTEM'	, 'QI0->QI0_DESC'};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK008'},;
				{'XB_TIPO'		, '5'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, ''},;
				{'XB_DESCRI'	, ''},;
				{'XB_DESCSPA'	, ''},;
				{'XB_DESCENG'	, ''},;
				{'XB_CONTEM'	, 'QI0->QI0_CODIGO'};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK008'},;
				{'XB_TIPO'		, '6'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, ''},;
				{'XB_DESCRI'	, ''},;
				{'XB_DESCSPA'	, ''},;
				{'XB_DESCENG'	, ''},;
				{'XB_CONTEM'	, "QI0->QI0_TIPO == '4' .AND. Tk510JFilter(3)"};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK009'},;
				{'XB_TIPO'		, '1'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, 'DB'},;
				{'XB_DESCRI'	, 'Tabela - Origem'},;
				{'XB_DESCSPA'	, 'Tabela - Origem'},;
				{'XB_DESCENG'	, 'Tabela - Origem'},;
				{'XB_CONTEM'	, 'QI0'};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK009'},;
				{'XB_TIPO'		, '2'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, '01'},;
				{'XB_DESCRI'	, 'Codigo'},;
				{'XB_DESCSPA'	, 'Codigo'},;
				{'XB_DESCENG'	, 'Codigo'},;
				{'XB_CONTEM'	, ''};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK009'},;
				{'XB_TIPO'		, '2'},;
				{'XB_SEQ'		, '02'},;
				{'XB_COLUNA'	, '03'},;
				{'XB_DESCRI'	, 'Descrição'},;
				{'XB_DESCSPA'	, 'Descrição'},;
				{'XB_DESCENG'	, 'Descrição'},;
				{'XB_CONTEM'	, ''};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK009'},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, '01'},;
				{'XB_DESCRI'	, 'Codigo'},;
				{'XB_DESCSPA'	, 'Codigo'},;
				{'XB_DESCENG'	, 'Codigo'},;
				{'XB_CONTEM'	, 'QI0->QI0_CODIGO'};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK009'},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, '02'},;
				{'XB_DESCRI'	, 'Descrição'},;
				{'XB_DESCSPA'	, 'Descrição'},;
				{'XB_DESCENG'	, 'Descrição'},;
				{'XB_CONTEM'	, 'QI0->QI0_DESC'};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK009'},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '02'},;
				{'XB_COLUNA'	, '01'},;
				{'XB_DESCRI'	, 'Codigo'},;
				{'XB_DESCSPA'	, 'Codigo'},;
				{'XB_DESCENG'	, 'Codigo'},;
				{'XB_CONTEM'	, 'QI0->QI0_CODIGO'};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK009'},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '02'},;
				{'XB_COLUNA'	, '02'},;
				{'XB_DESCRI'	, 'Descrição'},;
				{'XB_DESCSPA'	, 'Descrição'},;
				{'XB_DESCENG'	, 'Descrição'},;
				{'XB_CONTEM'	, 'QI0->QI0_DESC'};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK009'},;
				{'XB_TIPO'		, '5'},;
				{'XB_SEQ'		, ''},;
				{'XB_COLUNA'	, ''},;
				{'XB_DESCRI'	, ''},;
				{'XB_DESCSPA'	, ''},;
				{'XB_DESCENG'	, ''},;
				{'XB_CONTEM'	, 'QI0->QI0_CODIGO'};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK009'},;
				{'XB_TIPO'		, '6'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, ''},;
				{'XB_DESCRI'	, ''},;
				{'XB_DESCSPA'	, ''},;
				{'XB_DESCENG'	, ''},;
				{'XB_CONTEM'	, "QI0->QI0_TIPO == '3' .AND. Tk510JFilter(4)"};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK010'},;
				{'XB_TIPO'		, '1'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, 'DB'},;
				{'XB_DESCRI'	, 'Tabela - Causas'},;
				{'XB_DESCSPA'	, 'Tabela - Causas'},;
				{'XB_DESCENG'	, 'Tabela - Causas'},;
				{'XB_CONTEM'	, 'QI0'};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK010'},;
				{'XB_TIPO'		, '2'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, '01'},;
				{'XB_DESCRI'	, 'Codigo'},;
				{'XB_DESCSPA'	, 'Codigo'},;
				{'XB_DESCENG'	, 'Codigo'},;
				{'XB_CONTEM'	, ''};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK010'},;
				{'XB_TIPO'		, '2'},;
				{'XB_SEQ'		, '02'},;
				{'XB_COLUNA'	, '03'},;
				{'XB_DESCRI'	, 'Descrição'},;
				{'XB_DESCSPA'	, 'Descrição'},;
				{'XB_DESCENG'	, 'Descrição'},;
				{'XB_CONTEM'	, ''};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK010'},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, '01'},;
				{'XB_DESCRI'	, 'Codigo'},;
				{'XB_DESCSPA'	, 'Codigo'},;
				{'XB_DESCENG'	, 'Codigo'},;
				{'XB_CONTEM'	, 'QI0->QI0_CODIGO'};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK010'},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, '02'},;
				{'XB_DESCRI'	, 'Descrição'},;
				{'XB_DESCSPA'	, 'Descrição'},;
				{'XB_DESCENG'	, 'Descrição'},;
				{'XB_CONTEM'	, 'QI0->QI0_DESC'};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK010'},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '02'},;
				{'XB_COLUNA'	, '01'},;
				{'XB_DESCRI'	, 'Codigo'},;
				{'XB_DESCSPA'	, 'Codigo'},;
				{'XB_DESCENG'	, 'Codigo'},;
				{'XB_CONTEM'	, 'QI0->QI0_CODIGO'};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK010'},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '02'},;
				{'XB_COLUNA'	, '02'},;
				{'XB_DESCRI'	, 'Descrição'},;
				{'XB_DESCSPA'	, 'Descrição'},;
				{'XB_DESCENG'	, 'Descrição'},;
				{'XB_CONTEM'	, 'QI0->QI0_DESC'};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK010'},;
				{'XB_TIPO'		, '5'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, ''},;
				{'XB_DESCRI'	, ''},;
				{'XB_DESCSPA'	, ''},;
				{'XB_DESCENG'	, ''},;
				{'XB_CONTEM'	, 'QI0->QI0_CODIGO'};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK010'},;
				{'XB_TIPO'		, '6'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, ''},;
				{'XB_DESCRI'	, ''},;
				{'XB_DESCSPA'	, ''},;
				{'XB_DESCENG'	, ''},;
				{'XB_CONTEM'	, "QI0->QI0_TIPO == '1' .AND. Tk510JFilter(5)"};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK011'},;
				{'XB_TIPO'		, '1'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, 'DB'},;
				{'XB_DESCRI'	, 'Tabela - Efeitos'},;
				{'XB_DESCSPA'	, 'Tabela - Efeitos'},;
				{'XB_DESCENG'	, 'Tabela - Efeitos'},;
				{'XB_CONTEM'	, 'QI0'};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK011'},;
				{'XB_TIPO'		, '2'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, '01'},;
				{'XB_DESCRI'	, 'Codigo'},;
				{'XB_DESCSPA'	, 'Codigo'},;
				{'XB_DESCENG'	, 'Codigo'},;
				{'XB_CONTEM'	, ''};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK011'},;
				{'XB_TIPO'		, '2'},;
				{'XB_SEQ'		, '02'},;
				{'XB_COLUNA'	, '03'},;
				{'XB_DESCRI'	, 'Descrição'},;
				{'XB_DESCSPA'	, 'Descrição'},;
				{'XB_DESCENG'	, 'Descrição'},;
				{'XB_CONTEM'	, ''};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK011'},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, '01'},;
				{'XB_DESCRI'	, 'Codigo'},;
				{'XB_DESCSPA'	, 'Codigo'},;
				{'XB_DESCENG'	, 'Codigo'},;
				{'XB_CONTEM'	, 'QI0->QI0_CODIGO'};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK011'},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, '02'},;
				{'XB_DESCRI'	, 'Descrição'},;
				{'XB_DESCSPA'	, 'Descrição'},;
				{'XB_DESCENG'	, 'Descrição'},;
				{'XB_CONTEM'	, 'QI0->QI0_DESC'};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK011'},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '02'},;
				{'XB_COLUNA'	, '01'},;
				{'XB_DESCRI'	, 'Codigo'},;
				{'XB_DESCSPA'	, 'Codigo'},;
				{'XB_DESCENG'	, 'Codigo'},;
				{'XB_CONTEM'	, 'QI0->QI0_CODIGO'};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK011'},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '02'},;
				{'XB_COLUNA'	, '02'},;
				{'XB_DESCRI'	, 'Descrição'},;
				{'XB_DESCSPA'	, 'Descrição'},;
				{'XB_DESCENG'	, 'Descrição'},;
				{'XB_CONTEM'	, 'QI0->QI0_DESC'};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK011'},;
				{'XB_TIPO'		, '5'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, ''},;
				{'XB_DESCRI'	, ''},;
				{'XB_DESCSPA'	, ''},;
				{'XB_DESCENG'	, ''},;
				{'XB_CONTEM'	, 'QI0->QI0_CODIGO'};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK011'},;
				{'XB_TIPO'		, '6'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, ''},;
				{'XB_DESCRI'	, ''},;
				{'XB_DESCSPA'	, ''},;
				{'XB_DESCENG'	, ''},;
				{'XB_CONTEM'	, "QI0->QI0_TIPO == '2' .AND. Tk510JFilter(6)"};
			})	

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'CC2AGA'},;
				{'XB_TIPO'		, '1'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, 'DB'},;
				{'XB_DESCRI'	, 'Municipios clientes'},;
				{'XB_DESCSPA'	, 'Municipios clientes'},;
				{'XB_DESCENG'	, 'Municipios clientes'},;
				{'XB_CONTEM'	, "CC2"};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'CC2AGA'},;
				{'XB_TIPO'		, '2'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, '01'},;
				{'XB_DESCRI'	, 'Estado+cod.ibge'},;
				{'XB_DESCSPA'	, 'Estado+cod.ibge'},;
				{'XB_DESCENG'	, 'Estado+cod.ibge'},;
				{'XB_CONTEM'	, ""};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'CC2AGA'},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, '01'},;
				{'XB_DESCRI'	, 'Estado'},;
				{'XB_DESCSPA'	, 'Estado'},;
				{'XB_DESCENG'	, 'Estado'},;
				{'XB_CONTEM'	, "CC2_EST"};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'CC2AGA'},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, '02'},;
				{'XB_DESCRI'	, 'Cod.IBGE'},;
				{'XB_DESCSPA'	, 'Cod.IBGE'},;
				{'XB_DESCENG'	, 'Cod.IBGE'},;
				{'XB_CONTEM'	, "CC2_CODMUN"};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'CC2AGA'},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, '03'},;
				{'XB_DESCRI'	, 'Municipio'},;
				{'XB_DESCSPA'	, 'Municipio'},;
				{'XB_DESCENG'	, 'Municipio'},;
				{'XB_CONTEM'	, "CC2_MUN"};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'CC2AGA'},;
				{'XB_TIPO'		, '5'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, ''},;
				{'XB_DESCRI'	, ''},;
				{'XB_DESCSPA'	, ''},;
				{'XB_DESCENG'	, ''},;
				{'XB_CONTEM'	, "CC2->CC2_CODMUN"};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'CC2AGA'},;
				{'XB_TIPO'		, '6'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, ''},;
				{'XB_DESCRI'	, ''},;
				{'XB_DESCSPA'	, ''},;
				{'XB_DESCENG'	, ''},;
				{'XB_CONTEM'	, "A70CC2Fil()"};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'CC2AGA'},;
				{'XB_TIPO'		, '1'},;
				{'XB_SEQ'		, '02'},;
				{'XB_COLUNA'	, 'DB'},;
				{'XB_DESCRI'	, 'Municipios clientes'},;
				{'XB_DESCSPA'	, 'Municipios clientes'},;
				{'XB_DESCENG'	, 'Municipios clientes'},;
				{'XB_CONTEM'	, "CC2"};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'CC2AGA'},;
				{'XB_TIPO'		, '2'},;
				{'XB_SEQ'		, '02'},;
				{'XB_COLUNA'	, '02'},;
				{'XB_DESCRI'	, 'Municipio'},;
				{'XB_DESCSPA'	, 'Municipio'},;
				{'XB_DESCENG'	, 'Municipio'},;
				{'XB_CONTEM'	, ""};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'CC2AGA'},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '02'},;
				{'XB_COLUNA'	, '01'},;
				{'XB_DESCRI'	, 'Estado'},;
				{'XB_DESCSPA'	, 'Estado'},;
				{'XB_DESCENG'	, 'Estado'},;
				{'XB_CONTEM'	, "CC2_EST"};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'CC2AGA'},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '02'},;
				{'XB_COLUNA'	, '02'},;
				{'XB_DESCRI'	, 'Cod.IBGE'},;
				{'XB_DESCSPA'	, 'Cod.IBGE'},;
				{'XB_DESCENG'	, 'Cod.IBGE'},;
				{'XB_CONTEM'	, "CC2_CODMUN"};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'CC2AGA'},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '02'},;
				{'XB_COLUNA'	, '03'},;
				{'XB_DESCRI'	, 'Municipio'},;
				{'XB_DESCSPA'	, 'Municipio'},;
				{'XB_DESCENG'	, 'Municipio'},;
				{'XB_CONTEM'	, "CC2_MUN"};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'CC2AGA'},;
				{'XB_TIPO'		, '6'},;
				{'XB_SEQ'		, '02'},;
				{'XB_COLUNA'	, ''},;
				{'XB_DESCRI'	, ''},;
				{'XB_DESCSPA'	, ''},;
				{'XB_DESCENG'	, ''},;
				{'XB_CONTEM'	, "A70CC2Fil()"};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK013'},;
				{'XB_TIPO'		, '1'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, 'DB'},;
				{'XB_DESCRI'	, 'Cliente'},;
				{'XB_DESCSPA'	, 'Cliente'},;
				{'XB_DESCENG'	, 'Cliente'},;
				{'XB_CONTEM'	, "SA1"};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK013'},;
				{'XB_TIPO'		, '2'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, '01'},;
				{'XB_DESCRI'	, 'Codigo'},;
				{'XB_DESCSPA'	, 'Codigo'},;
				{'XB_DESCENG'	, 'Codigo'},;
				{'XB_CONTEM'	, ""};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK013'},;
				{'XB_TIPO'		, '2'},;
				{'XB_SEQ'		, '02'},;
				{'XB_COLUNA'	, '02'},;
				{'XB_DESCRI'	, 'Nome'},;
				{'XB_DESCSPA'	, 'Nome'},;
				{'XB_DESCENG'	, 'Nome'},;
				{'XB_CONTEM'	, ""};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK013'},;
				{'XB_TIPO'		, '2'},;
				{'XB_SEQ'		, '03'},;
				{'XB_COLUNA'	, '03'},;
				{'XB_DESCRI'	, 'CNPJ/CPF'},;
				{'XB_DESCSPA'	, 'CNPJ/CPF'},;
				{'XB_DESCENG'	, 'CNPJ/CPF'},;
				{'XB_CONTEM'	, ""};
			})


AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK013'},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, '01'},;
				{'XB_DESCRI'	, 'Codigo'},;
				{'XB_DESCSPA'	, 'Codigo'},;
				{'XB_DESCENG'	, 'Codigo'},;
				{'XB_CONTEM'	, "A1_COD"};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK013'},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, '02'},;
				{'XB_DESCRI'	, 'Loja'},;
				{'XB_DESCSPA'	, 'Loja'},;
				{'XB_DESCENG'	, 'Loja'},;
				{'XB_CONTEM'	, "A1_LOJA"};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK013'},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, '03'},;
				{'XB_DESCRI'	, 'Nome'},;
				{'XB_DESCSPA'	, 'Nome'},;
				{'XB_DESCENG'	, 'Nome'},;
				{'XB_CONTEM'	, "Substr(A1_NOME,1,30)"};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK013'},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '02'},;
				{'XB_COLUNA'	, '01'},;
				{'XB_DESCRI'	, 'Codigo'},;
				{'XB_DESCSPA'	, 'Codigo'},;
				{'XB_DESCENG'	, 'Codigo'},;
				{'XB_CONTEM'	, "A1_COD"};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK013'},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '02'},;
				{'XB_COLUNA'	, '02'},;
				{'XB_DESCRI'	, 'Loja'},;
				{'XB_DESCSPA'	, 'Loja'},;
				{'XB_DESCENG'	, 'Loja'},;
				{'XB_CONTEM'	, "A1_LOJA"};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK013'},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '02'},;
				{'XB_COLUNA'	, '03'},;
				{'XB_DESCRI'	, 'Nome'},;
				{'XB_DESCSPA'	, 'Nome'},;
				{'XB_DESCENG'	, 'Nome'},;
				{'XB_CONTEM'	, "Substr(A1_NOME,1,30)"};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK013'},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '03'},;
				{'XB_COLUNA'	, '01'},;
				{'XB_DESCRI'	, 'CNPJ/CPF'},;
				{'XB_DESCSPA'	, 'CNPJ/CPF'},;
				{'XB_DESCENG'	, 'CNPJ/CPF'},;
				{'XB_CONTEM'	, "A1_CGC"};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK013'},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '03'},;
				{'XB_COLUNA'	, '02'},;
				{'XB_DESCRI'	, 'Nome'},;
				{'XB_DESCSPA'	, 'Nome'},;
				{'XB_DESCENG'	, 'Nome'},;
				{'XB_CONTEM'	, "Substr(A1_NOME,1,30)"};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK013'},;
				{'XB_TIPO'		, '5'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, ''},;
				{'XB_DESCRI'	, ''},;
				{'XB_DESCSPA'	, ''},;
				{'XB_DESCENG'	, ''},;
				{'XB_CONTEM'	, "SA1->A1_COD+SA1->A1_LOJA"};
			})	
			
AAdd(aRetSXB, {	{'XB_ALIAS'		, 'CNTOS'},;
				{'XB_TIPO'		, '1'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, 'RE'},;
				{'XB_DESCRI'	, 'Contatos'},;
				{'XB_DESCSPA'	, 'Contatos'},;
				{'XB_DESCENG'	, 'Contatos'},;
				{'XB_CONTEM'	, "SU5"};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'CNTOS'},;
				{'XB_TIPO'		, '2'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, '01'},;
				{'XB_DESCRI'	, 'Codigo'},;
				{'XB_DESCSPA'	, 'Codigo'},;
				{'XB_DESCENG'	, 'Codigo'},;
				{'XB_CONTEM'	, 'At450Contatos("M->AB6_CODCLI","M->AB6_LOJA")'};
			})			
 			
AAdd(aRetSXB, {	{'XB_ALIAS'		, 'CNTOS'},;
				{'XB_TIPO'		, '5'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, ''},;
				{'XB_DESCRI'	, ''},;
				{'XB_DESCSPA'	, ''},;
				{'XB_DESCENG'	, ''},;
				{'XB_CONTEM'	,'SU5->U5_CODCONT'};
			})	

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'ADK'},;
				{'XB_TIPO'		, '1'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, 'DB'},;
				{'XB_DESCRI'	, 'Un. de Negocio'},;
				{'XB_DESCSPA'	, 'Un. de Negocio'},;
				{'XB_DESCENG'	, 'Un. de Negocio'},;
				{'XB_CONTEM'	,'ADK'};
			})	

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'ADK'},;
				{'XB_TIPO'		, '2'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, '01'},;
				{'XB_DESCRI'	, 'Codigo'},;
				{'XB_DESCSPA'	, 'Codigo'},;
				{'XB_DESCENG'	, 'Codigo'},;
				{'XB_CONTEM'	,'ADK'};
			})	

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'ADK'},;
				{'XB_TIPO'		, '2'},;
				{'XB_SEQ'		, '02'},;
				{'XB_COLUNA'	, '02'},;
				{'XB_DESCRI'	, 'Nome'},;
				{'XB_DESCSPA'	, 'Nome'},;
				{'XB_DESCENG'	, 'Nome'},;
				{'XB_CONTEM'	,'ADK'};
			})	

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'ADK'},;
				{'XB_TIPO'		, '2'},;
				{'XB_SEQ'		, '03'},;
				{'XB_COLUNA'	, '03'},;
				{'XB_DESCRI'	, 'CNPJ'},;
				{'XB_DESCSPA'	, 'CNPJ'},;
				{'XB_DESCENG'	, 'CNPJ'},;
				{'XB_CONTEM'	,'ADK'};
			})	

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'ADK'},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, '01'},;
				{'XB_DESCRI'	, 'Codigo'},;
				{'XB_DESCSPA'	, 'Codigo'},;
				{'XB_DESCENG'	, 'Codigo'},;
				{'XB_CONTEM'	,'ADK_COD'};
			})	

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'ADK'},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, '02'},;
				{'XB_DESCRI'	, 'Nome'},;
				{'XB_DESCSPA'	, 'Nome'},;
				{'XB_DESCENG'	, 'Nome'},;
				{'XB_CONTEM'	,'ADK_NOME'};
			})	

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'ADK'},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, '03'},;
				{'XB_DESCRI'	, 'CNPJ'},;
				{'XB_DESCSPA'	, 'CNPJ'},;
				{'XB_DESCENG'	, 'CNPJ'},;
				{'XB_CONTEM'	,'ADK_CNPJ'};
			})	

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'ADK'},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, '04'},;
				{'XB_DESCRI'	, 'Razao Social'},;
				{'XB_DESCSPA'	, 'Razao Social'},;
				{'XB_DESCENG'	, 'Razao Social'},;
				{'XB_CONTEM'	,'ADK_RAZAO'};
			})	

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'ADK'},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, '05'},;
				{'XB_DESCRI'	, 'Responsavel'},;
				{'XB_DESCSPA'	, 'Responsavel'},;
				{'XB_DESCENG'	, 'Responsavel'},;
				{'XB_CONTEM'	,'ADK_RESP'};
			})	

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'ADK'},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, '06'},;
				{'XB_DESCRI'	, 'Nome do Responsavel'},;
				{'XB_DESCSPA'	, 'Nome do Responsavel'},;
				{'XB_DESCENG'	, 'Nome do Responsavel'},;
				{'XB_CONTEM'	,'Posicione("SA3",1,xFilial("SA3")+ADK->ADK_RESP,"A3_NOME")'};
			})	

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'ADK'},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '02'},;
				{'XB_COLUNA'	, '01'},;
				{'XB_DESCRI'	, 'Nome'},;
				{'XB_DESCSPA'	, 'Nome'},;
				{'XB_DESCENG'	, 'Nome'},;
				{'XB_CONTEM'	,'ADK_NOME'};
			})	

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'ADK'},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '02'},;
				{'XB_COLUNA'	, '02'},;
				{'XB_DESCRI'	, 'Codigo'},;
				{'XB_DESCSPA'	, 'Codigo'},;
				{'XB_DESCENG'	, 'Codigo'},;
				{'XB_CONTEM'	,'ADK_COD'};
			})	

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'ADK'},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '02'},;
				{'XB_COLUNA'	, '03'},;
				{'XB_DESCRI'	, 'CNPJ'},;
				{'XB_DESCSPA'	, 'CNPJ'},;
				{'XB_DESCENG'	, 'CNPJ'},;
				{'XB_CONTEM'	,'ADK_CNPJ'};
			})	

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'ADK'},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '02'},;
				{'XB_COLUNA'	, '04'},;
				{'XB_DESCRI'	, 'Razao Social'},;
				{'XB_DESCSPA'	, 'Razao Social'},;
				{'XB_DESCENG'	, 'Razao Social'},;
				{'XB_CONTEM'	,'ADK_RAZAO'};
			})	

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'ADK'},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '02'},;
				{'XB_COLUNA'	, '05'},;
				{'XB_DESCRI'	, 'Responsavel'},;
				{'XB_DESCSPA'	, 'Responsavel'},;
				{'XB_DESCENG'	, 'Responsavel'},;
				{'XB_CONTEM'	,'ADK_RESP'};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'ADK'},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '02'},;
				{'XB_COLUNA'	, '06'},;
				{'XB_DESCRI'	, 'Nome do Responsavel'},;
				{'XB_DESCSPA'	, 'Nome do Responsavel'},;
				{'XB_DESCENG'	, 'Nome do Responsavel'},;
				{'XB_CONTEM'	,'Posicione("SA3",1,xFilial("SA3")+ADK->ADK_RESP,"A3_NOME")'};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'ADK'},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '03'},;
				{'XB_COLUNA'	, '01'},;
				{'XB_DESCRI'	, 'CNPJ'},;
				{'XB_DESCSPA'	, 'CNPJ'},;
				{'XB_DESCENG'	, 'CNPJ'},;
				{'XB_CONTEM'	,'ADK_CNPJ'};
			})	

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'ADK'},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '03'},;
				{'XB_COLUNA'	, '02'},;
				{'XB_DESCRI'	, 'Codigo'},;
				{'XB_DESCSPA'	, 'Codigo'},;
				{'XB_DESCENG'	, 'Codigo'},;
				{'XB_CONTEM'	,'ADK_COD'};
			})	

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'ADK'},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '03'},;
				{'XB_COLUNA'	, '03'},;
				{'XB_DESCRI'	, 'Nome'},;
				{'XB_DESCSPA'	, 'Nome'},;
				{'XB_DESCENG'	, 'Nome'},;
				{'XB_CONTEM'	,'ADK_NOME'};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'ADK'},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '03'},;
				{'XB_COLUNA'	, '04'},;
				{'XB_DESCRI'	, 'Razao Social'},;
				{'XB_DESCSPA'	, 'Razao Social'},;
				{'XB_DESCENG'	, 'Razao Social'},;
				{'XB_CONTEM'	,'ADK_RAZAO'};
			})	

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'ADK'},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '03'},;
				{'XB_COLUNA'	, '05'},;
				{'XB_DESCRI'	, 'Responsavel'},;
				{'XB_DESCSPA'	, 'Responsavel'},;
				{'XB_DESCENG'	, 'Responsavel'},;
				{'XB_CONTEM'	,'ADK_RESP'};
			})	

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'ADK'},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '03'},;
				{'XB_COLUNA'	, '06'},;
				{'XB_DESCRI'	, 'Nome do Responsavel'},;
				{'XB_DESCSPA'	, 'Nome do Responsavel'},;
				{'XB_DESCENG'	, 'Nome do Responsavel'},;
				{'XB_CONTEM'	,'Posicione("SA3",1,xFilial("SA3")+ADK->ADK_RESP,"A3_NOME")'};
			})	

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'ADK'},;
				{'XB_TIPO'		, '5'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, ''},;
				{'XB_DESCRI'	, ''},;
				{'XB_DESCSPA'	, ''},;
				{'XB_DESCENG'	, ''},;
				{'XB_CONTEM'	,'ADK->ADK_COD'};
			})	

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'CTOENT'},;
				{'XB_TIPO'		, '1'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, 'RE'},;
				{'XB_DESCRI'	, 'Contatos'},;
				{'XB_DESCSPA'	, 'Contatos'},;
				{'XB_DESCENG'	, 'Contatos'},;
				{'XB_CONTEM'	,'AC8'};
			})	

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'CTOENT'},;
				{'XB_TIPO'		, '2'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, '01'},;
				{'XB_DESCRI'	, 'Contatos'},;
				{'XB_DESCSPA'	, 'Contatos'},;
				{'XB_DESCENG'	, 'Contatos'},;
				{'XB_CONTEM'	,'TkFilAC8()'};
			})	
	
AAdd(aRetSXB, {	{'XB_ALIAS'		, 'CTOENT'},;
				{'XB_TIPO'		, '5'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, ''},;
				{'XB_DESCRI'	, ''},;
				{'XB_DESCSPA'	, ''},;
				{'XB_DESCENG'	, ''},;
				{'XB_CONTEM'	,'AC8->AC8_CODCON'};
			})	

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK002'},;
				{'XB_TIPO'		, '1'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, 'RE'},;
				{'XB_DESCRI'	, 'Selecao de Entidades'},;
				{'XB_DESCSPA'	, 'Selecao de Entidades'},;
				{'XB_DESCENG'	, 'Selecao de Entidades'},;
				{'XB_CONTEM'	,'SX5'};
			})
 
AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK002'},;
				{'XB_TIPO'		, '2'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, '01'},;
				{'XB_DESCRI'	, ''},;
				{'XB_DESCSPA'	, ''},;
				{'XB_DESCENG'	, ''},;
				{'XB_CONTEM'	,'TkSelEnt(.T.)'};
			})
			
AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK002'},;
				{'XB_TIPO'		, '5'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, ''},;
				{'XB_DESCRI'	, ''},;
				{'XB_DESCSPA'	, ''},;
				{'XB_DESCENG'	, ''},;
				{'XB_CONTEM'	,'SU5->U5_CODCONT'};
			})
			
AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK003'},;
				{'XB_TIPO'		, '1'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, 'RE'},;
				{'XB_DESCRI'	, 'Assuntos'},;
				{'XB_DESCSPA'	, 'Assuntos'},;
				{'XB_DESCENG'	, 'Assuntos'},;
				{'XB_CONTEM'	,'SX5'};
			})
   
AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK003'},;
				{'XB_TIPO'		, '2'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, '01'},;
				{'XB_DESCRI'	, ''},;
				{'XB_DESCSPA'	, ''},;
				{'XB_DESCENG'	, ''},;
				{'XB_CONTEM'	,'TMK510SUBJ()'};
			})                
                 
AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK003'},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, '02'},;
				{'XB_DESCRI'	, 'Nome'},;
				{'XB_DESCSPA'	, 'Nome'},;
				{'XB_DESCENG'	, 'Nome'},;
				{'XB_CONTEM'	,'KQ_NOME'};
			})			
			
AAdd(aRetSXB, {	{'XB_ALIAS'		, 'TMK003'},;
				{'XB_TIPO'		, '5'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, ''},;
				{'XB_DESCRI'	, ''},;
				{'XB_DESCSPA'	, ''},;
				{'XB_DESCENG'	, ''},;
				{'XB_CONTEM'	,'SX5->X5_CHAVE'};
			})			
 			
AAdd(aRetSXB, {	{'XB_ALIAS'		, 'SKY'},;
				{'XB_TIPO'		, '1'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, 'DB'},;
				{'XB_DESCRI'	, 'Modelo de Workflow'},;
				{'XB_DESCSPA'	, 'Modelo de Workflow'},;
				{'XB_DESCENG'	, 'Modelo de Workflow'},;
				{'XB_CONTEM'	,'SKY'};
			})	
			
AAdd(aRetSXB, {	{'XB_ALIAS'		, 'SKY'},;
				{'XB_TIPO'		, '2'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, '01'},;
				{'XB_DESCRI'	, 'Codigo'},;
				{'XB_DESCSPA'	, 'Codigo'},;
				{'XB_DESCENG'	, 'Codigo'},;
				{'XB_CONTEM'	,'SKY'};
			})			
			
AAdd(aRetSXB, {	{'XB_ALIAS'		, 'SKY'},;
				{'XB_TIPO'		, '3'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, '01'},;
				{'XB_DESCRI'	, 'Cadastra Novo'},;
				{'XB_DESCSPA'	, 'Cadastra Novo'},;
				{'XB_DESCENG'	, 'Cadastra Novo'},;
				{'XB_CONTEM'	,'01'};
			})		
			
AAdd(aRetSXB, {	{'XB_ALIAS'		, 'SKY'},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, '01'},;
				{'XB_DESCRI'	, 'Codigo'},;
				{'XB_DESCSPA'	, 'Codigo'},;
				{'XB_DESCENG'	, 'Codigo'},;
				{'XB_CONTEM'	,'KY_CODIGO'};
			})			

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'SKY'},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, '02'},;
				{'XB_DESCRI'	, 'Descricao'},;
				{'XB_DESCSPA'	, 'Descricao'},;
				{'XB_DESCENG'	, 'Descricao'},;
				{'XB_CONTEM'	,'KY_DESC'};
			})                     
			
AAdd(aRetSXB, {	{'XB_ALIAS'		, 'SKY'},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, '03'},;
				{'XB_DESCRI'	, 'Tipo de WF'},;
				{'XB_DESCSPA'	, 'Tipo de WF'},;
				{'XB_DESCENG'	, 'Tipo de WF'},;
				{'XB_CONTEM'	,'KY_TPWF'};
			})  			
			
AAdd(aRetSXB, {	{'XB_ALIAS'		, 'SKY'},;
				{'XB_TIPO'		, '5'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, ''},;
				{'XB_DESCRI'	, ''},;
				{'XB_DESCSPA'	, ''},;
				{'XB_DESCENG'	, ''},;
				{'XB_CONTEM'	,'SKY->KY_CODIGO'};
			}) 				

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'SKA'},;
				{'XB_TIPO'		, '1'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, 'DB'},;
				{'XB_DESCRI'	, 'TeleAtendimento'},;
				{'XB_DESCSPA'	, 'TeleAtendimento'},;
				{'XB_DESCENG'	, 'TeleAtendimento'},;
				{'XB_CONTEM'	,'SKA'};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'SKA'},;
				{'XB_TIPO'		, '2'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, '01'},;
				{'XB_DESCRI'	, 'Codigo'},;
				{'XB_DESCSPA'	, 'Codigo'},;
				{'XB_DESCENG'	, 'Codigo'},;
				{'XB_CONTEM'	,''};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'SKA'},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, '01'},;
				{'XB_DESCRI'	, 'Codigo'},;
				{'XB_DESCSPA'	, 'Codigo'},;
				{'XB_DESCENG'	, 'Codigo'},;
				{'XB_CONTEM'	,'KA_CODIGO'};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'SKA'},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, '02'},;
				{'XB_DESCRI'	, ''},;
				{'XB_DESCSPA'	, ''},;
				{'XB_DESCENG'	, ''},;
				{'XB_CONTEM'	,'KA_NOME'};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'SKA'},;
				{'XB_TIPO'		, '5'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, ''},;
				{'XB_DESCRI'	, ''},;
				{'XB_DESCSPA'	, ''},;
				{'XB_DESCENG'	, ''},;
				{'XB_CONTEM'	,'SKA->KA_CODIGO'};
			})
			
AAdd(aRetSXB, {	{'XB_ALIAS'		, 'SKX'},;
				{'XB_TIPO'		, '1'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, 'DB'},;
				{'XB_DESCRI'	, 'Entidades Hab. SLA'},;
				{'XB_DESCSPA'	, 'Entidades Hab. SLA'},;
				{'XB_DESCENG'	, 'Entidades Hab. SLA'},;
				{'XB_CONTEM'	,'SKX'};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'SKX'},;
				{'XB_TIPO'		, '2'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, '01'},;
				{'XB_DESCRI'	, 'Nome Entid.'},;
				{'XB_DESCSPA'	, 'Nome Entid.'},;
				{'XB_DESCENG'	, 'Nome Entid.'},;
				{'XB_CONTEM'	,''};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'SKX'},;
				{'XB_TIPO'		, '3'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, '01'},;
				{'XB_DESCRI'	, 'Cadastra Novo'},;
				{'XB_DESCSPA'	, 'Cadastra Novo'},;
				{'XB_DESCENG'	, 'Cadastra Novo'},;
				{'XB_CONTEM'	,'01'};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'SKX'},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, '01'},;
				{'XB_DESCRI'	, 'Nome Entid.'},;
				{'XB_DESCSPA'	, 'Nome Entid.'},;
				{'XB_DESCENG'	, 'Nome Entid.'},;
				{'XB_CONTEM'	,'KX_NOMEENT'};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'SKX'},;
				{'XB_TIPO'		, '5'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, ''},;
				{'XB_DESCRI'	, ''},;
				{'XB_DESCSPA'	, ''},;
				{'XB_DESCENG'	, ''},;
				{'XB_CONTEM'	,'SKX->KX_NOMEENT'};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'SK8'},;
				{'XB_TIPO'		, '1'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, 'DB'},;
				{'XB_DESCRI'	, 'Responsaveis SLA'},;
				{'XB_DESCSPA'	, 'Responsaveis SLA'},;
				{'XB_DESCENG'	, 'Responsaveis SLA'},;
				{'XB_CONTEM'	,'SK8'};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'SK8'},;
				{'XB_TIPO'		, '2'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, '01'},;
				{'XB_DESCRI'	, 'Cod Respons.'},;
				{'XB_DESCSPA'	, 'Cod Respons.'},;
				{'XB_DESCENG'	, 'Cod Respons.'},;
				{'XB_CONTEM'	,''};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'SK8'},;
				{'XB_TIPO'		, '3'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, '01'},;
				{'XB_DESCRI'	, 'Cadastra Novo'},;
				{'XB_DESCSPA'	, 'Cadastra Novo'},;
				{'XB_DESCENG'	, 'Cadastra Novo'},;
				{'XB_CONTEM'	,'01'};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'SK8'},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, '01'},;
				{'XB_DESCRI'	, 'Cod Respons.'},;
				{'XB_DESCSPA'	, 'Cod Respons.'},;
				{'XB_DESCENG'	, 'Cod Respons.'},;
				{'XB_CONTEM'	,'K8_CODRESP'};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'SK8'},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, '02'},;
				{'XB_DESCRI'	, 'Nome Respons.'},;
				{'XB_DESCSPA'	, 'Nome Respons.'},;
				{'XB_DESCENG'	, 'Nome Respons.'},;
				{'XB_CONTEM'	,'K8_NOME'};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'SK8'},;
				{'XB_TIPO'		, '5'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, ''},;
				{'XB_DESCRI'	, ''},;
				{'XB_DESCSPA'	, ''},;
				{'XB_DESCENG'	, ''},;
				{'XB_CONTEM'	,'SK8->K8_CODRESP'};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'SUI'},;
				{'XB_TIPO'		, '1'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, 'DB'},;
				{'XB_DESCRI'	, 'Servicos de SLA'},;
				{'XB_DESCSPA'	, 'Servicos de SLA'},;
				{'XB_DESCENG'	, 'Servicos de SLA'},;
				{'XB_CONTEM'	,'SUI'};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'SUI'},;
				{'XB_TIPO'		, '2'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, '01'},;
				{'XB_DESCRI'	, 'Codigo'},;
				{'XB_DESCSPA'	, 'Codigo'},;
				{'XB_DESCENG'	, 'Codigo'},;
				{'XB_CONTEM'	,''};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'SUI'},;
				{'XB_TIPO'		, '3'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, '01'},;
				{'XB_DESCRI'	, 'Cadastra Novo'},;
				{'XB_DESCSPA'	, 'Cadastra Novo'},;
				{'XB_DESCENG'	, 'Cadastra Novo'},;
				{'XB_CONTEM'	,'01'};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'SUI'},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, '01'},;
				{'XB_DESCRI'	, 'Codigo'},;
				{'XB_DESCSPA'	, 'Codigo'},;
				{'XB_DESCENG'	, 'Codigo'},;
				{'XB_CONTEM'	,'UI_CODIGO'};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'SUI'},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, '02'},;
				{'XB_DESCRI'	, 'Nome'},;
				{'XB_DESCSPA'	, 'Nome'},;
				{'XB_DESCENG'	, 'Nome'},;
				{'XB_CONTEM'	,'UI_NOME'};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'SUI'},;
				{'XB_TIPO'		, '5'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, ''},;
				{'XB_DESCRI'	, ''},;
				{'XB_DESCSPA'	, ''},;
				{'XB_DESCENG'	, ''},;
				{'XB_CONTEM'	,'SUI->UI_CODIGO'};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'SUT'},;
				{'XB_TIPO'		, '1'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, 'DB'},;
				{'XB_DESCRI'	, 'Ind. Gerenciais'},;
				{'XB_DESCSPA'	, 'Ind. Gerenciais'},;
				{'XB_DESCENG'	, 'Ind. Gerenciais'},;
				{'XB_CONTEM'	,'SUT'};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'SUT'},;
				{'XB_TIPO'		, '2'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, '01'},;
				{'XB_DESCRI'	, 'Codigo'},;
				{'XB_DESCSPA'	, 'Codigo'},;
				{'XB_DESCENG'	, 'Codigo'},;
				{'XB_CONTEM'	,''};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'SUT'},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, '01'},;
				{'XB_DESCRI'	, 'Codigo'},;
				{'XB_DESCSPA'	, 'Codigo'},;
				{'XB_DESCENG'	, 'Codigo'},;
				{'XB_CONTEM'	,'UT_CODIGO'};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'SUT'},;
				{'XB_TIPO'		, '4'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, '02'},;
				{'XB_DESCRI'	, 'Nome'},;
				{'XB_DESCSPA'	, 'Nome'},;
				{'XB_DESCENG'	, 'Nome'},;
				{'XB_CONTEM'	,'UT_NOME'};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'SUT'},;
				{'XB_TIPO'		, '5'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, ''},;
				{'XB_DESCRI'	, ''},;
				{'XB_DESCSPA'	, ''},;
				{'XB_DESCENG'	, ''},;
				{'XB_CONTEM'	,'SUT->UT_CODIGO'};
			})

AAdd(aRetSXB, {	{'XB_ALIAS'		, 'SUT'},;
				{'XB_TIPO'		, '6'},;
				{'XB_SEQ'		, '01'},;
				{'XB_COLUNA'	, ''},;
				{'XB_DESCRI'	, ''},;
				{'XB_DESCSPA'	, ''},;
				{'XB_DESCENG'	, ''},;
				{'XB_CONTEM'	,"SUT->UT_ATIVO=='1'"};
			})
			
	
Return(aRetSXB)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ TMKAtuHLP³Autor  ³ Vendas - CRM          ³Data  ³14/01/2009|±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de processamento da gravacao do HELP                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Atualizacao SIGATMK                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMKATUHLP()
Local aHelpPor	:=	{}	
Conout('Atualizando help.')
UpdModAtend()

PutHelp("PTK510IAS",{"A equipe não possue o assunto deste ","chamado em seu perfil de atendimento. ","O chamado não será compartilhado ","com esta equipe. ","Nome da equipe: "},;
	{"A equipe não possue o assunto deste ","chamado em seu perfil de atendimento. ","O chamado não será compartilhado ","com esta equipe. ","Nome da equipe: "},;
	{"A equipe não possue o assunto deste ","chamado em seu perfil de atendimento. ","O chamado não será compartilhado ","com esta equipe. ","Nome da equipe: "},.F.)
                   

PutHelp("STK510IAS",{"Associar o assunto deste chamado ", "ao Grupo de Atendimento desta equipe."},;
	{"Associar o assunto deste chamado ", "ao Grupo de Atendimento desta equipe."},;
	{"Associar o assunto deste chamado ", "ao Grupo de Atendimento desta equipe."},.F.)	

aHelpPor := {"Turno que será utilizado para ",;
			  "o cálculo da data de SLA. (Quando",;
			  "não preenchido, utiliza o turno do",;
			  "servico SLA"}
PutHelp("PU0_TURNO",aHelpPor,aHelpPor,aHelpPor,.T.)	

aHelpPor := {"Turno que será utilizado para ",;
			  "o cálculo da data de SLA. (Sobrepoe",;
			  "as outras opcoes de calendario ",;
			  "desse cadastro"}
PutHelp("PK6_TURNO",aHelpPor,aHelpPor,aHelpPor,.T.)

PutHelp("PREABREHD",{"O chamado encontra-se encerrado.             "},;	 
	{"O chamado encontra-se encerrado.             "},;	 
	{"O chamado encontra-se encerrado.             "},.F.)
	
PutHelp("SREABREHD",{"Este chamado será reaberto."},;
	{"Este chamado será reaberto."},;
	{"Este chamado será reaberto."},.F.)

PutHelp("PCTIINBOUND",{"A conexão CTI não está habilitada para ", "o atendimento Receptivo."},;	 
	{"A conexão CTI não está habilitada para ", "o atendimento Receptivo."},;	 
	{"A conexão CTI não está habilitada para ", "o atendimento Receptivo."},.F.)
	
PutHelp("SCTIINBOUND",{"Procure o administrador do sistema e " , "verifique as configurações do CTI."},;
	{"Procure o administrador do sistema e " , "verifique as configurações do CTI."},;
	{"Procure o administrador do sistema e " , "verifique as configurações do CTI."},.F.)  

aHelpPor	:= 	{"Filial do sistema.                    "}
PutHelp("PAGA_FILIAL",aHelpPor,aHelpPor,aHelpPor,.T.) 

aHelpPor	:= 	{"Tabela da entidade relacionada.     "}
PutHelp("PAGA_ENTIDA",aHelpPor,aHelpPor,aHelpPor,.T.)		

aHelpPor	:= 	{"Código da entidade.                 "}
PutHelp("PAGA_CODENT",aHelpPor,aHelpPor,aHelpPor,.T.)

aHelpPor := {	"Define o tipo de endereço.            "	,;
				"Este campo permite definir diferentes "	,;
				"tipos de endereço para cada endereço  "	,;
				"informado.							   "	}
				
PutHelp("PAGA_TIPO",aHelpPor,aHelpPor,aHelpPor,.T.)	

aHelpPor := {	"Define se o endereço deverá ser       "	,;
				"considerado como padrão.              "	,;
				"Este campo tem como objetivo manter   "	,;
				"atualizado os campos relativos ao     "	,;
				"endereço existentes no SU5.           "	}
			      
PutHelp("PAGA_PADRAO",aHelpPor,aHelpPor,aHelpPor,.T.)

aHelpPor	:= 	{	"CEP da entidade."	}
PutHelp("PAGA_CEP",aHelpPor,aHelpPor,aHelpPor,.T.)

aHelpPor	:= 	{	"Bairro da entidade."	}
PutHelp("PAGA_BAIRRO",aHelpPor,aHelpPor,aHelpPor,.T.)

aHelpPor	:= 	{	"Descrição do município."	}
PutHelp("PAGA_MUNDES",aHelpPor,aHelpPor,aHelpPor,.T.)	

aHelpPor	:= 	{	"Código do estado."	}
PutHelp("PAGA_EST",aHelpPor,aHelpPor,aHelpPor,.T.)

aHelpPor	:= 	{	"Código do município."	}
PutHelp("PAGA_MUN",aHelpPor,aHelpPor,aHelpPor,.T.)	

aHelpPor	:= 	{	"Código do país."	}
PutHelp("PAGA_PAIS",aHelpPor,aHelpPor,aHelpPor,.T.)	

aHelpPor	:= 	{	"Descrição do país."	}
PutHelp("PAGA_PAISDE",aHelpPor,aHelpPor,aHelpPor,.T.)

aHelpPor	:= 	{	"Dados complementares do endereço."	}
PutHelp("PAGA_COMP",aHelpPor,aHelpPor,aHelpPor,.T.)	

aHelpPor	:= 	{"Filial do sistema.                    "}
PutHelp("PAGB_FILIAL",aHelpPor,aHelpPor,aHelpPor,.T.)

aHelpPor	:= 	{"Código de identificação do telefone."}
PutHelp("PAGB_CODIGO",aHelpPor,aHelpPor,aHelpPor,.T.)	

aHelpPor	:= 	{"Tabela da entidade relacionada.     "}
PutHelp("PAGB_ENTIDA",aHelpPor,aHelpPor,aHelpPor,.T.)

aHelpPor	:= 	{"Código da entidade.                 "}
PutHelp("PAGB_CODENT",aHelpPor,aHelpPor,aHelpPor,.T.)

aHelpPor := {	"Define o tipo de telefone.            "	,;
				"Cada tipo de telefone está relacionado"	,;
				"ao seu respectivo representante na    "	,;
				"tabela SU5.                           "	}			

PutHelp("PAGB_TIPO",aHelpPor,aHelpPor,aHelpPor,.T.)

aHelpPor := {	"Define se o telefone deverá ser       "	,;
				"considerado como padrão.              "	,;
				"Este campo tem como objetivo manter   "	,;
				"atualizado o campo relativo ao tipo   "	,;
				"de telefone existente no SU5.         "	}
			      
PutHelp("PAGB_PADRAO",aHelpPor,aHelpPor,aHelpPor,.T.)	

aHelpPor	:= 	{	"DDI do telefone."	}
PutHelp("PAGB_DDI",aHelpPor,aHelpPor,aHelpPor,.T.)	

aHelpPor	:= 	{	"DDD do telefone."	}
PutHelp("PAGB_DDD",aHelpPor,aHelpPor,aHelpPor,.T.)	

aHelpPor	:= 	{	"Telefone da entidade."	}
PutHelp("PAGB_TELEFO",aHelpPor,aHelpPor,aHelpPor,.T.)

aHelpPor	:= 	{	"Dados complementares do telefone."	}
PutHelp("PAGB_COMP",aHelpPor,aHelpPor,aHelpPor,.T.)

aHelpPor	:= 	{	"Código da AGA com as informações"	,;
					"do endereço do contato."			}
PutHelp("PU5_CODAGA",aHelpPor,aHelpPor,aHelpPor,.T.)

aHelpPor	:= 	{	"Código da AGB com as informações"	,;
					"do telefone residêncial."			}
PutHelp("PU5_AGBRES",aHelpPor,aHelpPor,aHelpPor,.T.)

aHelpPor	:= 	{	"Código da AGB com as informações"	,;
					"do telefone celular."		   		}
PutHelp("PU5_AGBCEL",aHelpPor,aHelpPor,aHelpPor,.T.)

aHelpPor	:= 	{	"Código da AGB com as informações"	,;
					"do fax."					   		}
PutHelp("PU5_AGBFAX",aHelpPor,aHelpPor,aHelpPor,.T.)

aHelpPor	:= 	{	"Código da AGB com as informações"	,;
					"do telefone comercial."	   		}
PutHelp("PU5_AGBCOM",aHelpPor,aHelpPor,aHelpPor,.T.)			
				
aHelpPor	:= 	{"Código de identificação do endereço."}
PutHelp("PAGA_CODIGO",aHelpPor,aHelpPor,aHelpPor,.T.)	

aHelpPor	:= 	{	"Endereço da entidade."	}
PutHelp("PAGA_END",aHelpPor,aHelpPor,aHelpPor,.T.)	

aHelpPor := {"Numero da proposta"}

PutHelp("PCJ_PROPOST",aHelpPor,aHelpPor,aHelpPor,.T.)	

aHelpPor := 	{"Nao e possivel excluir a Oportunidade de",;
				 "Venda pois existe Proposta Comercial ou.",;
				 "Orcamento."}
PutHelp("PFTDOVPROP",aHelpPor,aHelpPor,aHelpPor,.T.)

aPHelpPor := { "Ordem de serviço de inicial." }
PutHelp(".TMK06901.",aPHelpPor,aPHelpPor,aPHelpPor,.T.)	

aPHelpPor := { "Ordem de serviço de final." }
PutHelp(".TMK06902.",aPHelpPor,aPHelpPor,aPHelpPor,.T.)					

Return(Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMKAtuSX1 ³Autor  ³ Vendas - CRM          ³Data  ³14/01/2009|±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos SX1                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao TMK                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMKATUSX1()
PutSx1("TMKR501","11","Exibe sub-equipes ?","Exibe sub-equipes ?","Exibe sub-equipes ?","MV_CH0",;
	"N" ,1,0,1,"C","",;
	"", "","",;
	"MV_PAR11","Sim","Sim","Sim","",;
	"Não","Não","Não",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o relatório deverá exibir as equipes associadas (Grupo Superior)."},;
	{"Informe o relatório deverá exibir as equipes associadas (Grupo Superior)."},;
	{"Informe o relatório deverá exibir as equipes associadas (Grupo Superior)."},;
	"Informe o relatório deverá exibir as equipes associadas (Grupo Superior).") 
	
PutSx1("TMKR502","13","Exibe sub-equipes ?","Exibe sub-equipes ?","Exibe sub-equipes ?","MV_CH0",;
	"N" ,1,0,1,"C","",;
	"", "","",;
	"MV_PAR13","Sim","Sim","Sim","",;
	"Não","Não","Não",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o relatório deverá exibir as equipes associadas (Grupo Superior)."},;
	{"Informe o relatório deverá exibir as equipes associadas (Grupo Superior)."},;
	{"Informe o relatório deverá exibir as equipes associadas (Grupo Superior)."},;
	"Informe o relatório deverá exibir as equipes associadas (Grupo Superior).")  
	
PutSx1("TMKR503","15","Exibe sub-equipes ?","Exibe sub-equipes ?","Exibe sub-equipes ?","MV_CH0",;
	"N" ,1,0,1,"C","",;
	"", "","",;
	"MV_PAR15","Sim","Sim","Sim","",;
	"Não","Não","Não",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o relatório deverá exibir as equipes associadas (Grupo Superior)."},;
	{"Informe o relatório deverá exibir as equipes associadas (Grupo Superior)."},;
	{"Informe o relatório deverá exibir as equipes associadas (Grupo Superior)."},;
	"Informe o relatório deverá exibir as equipes associadas (Grupo Superior).")							

PutSx1("TMKR504","15","Exibe sub-equipes ?","Exibe sub-equipes ?","Exibe sub-equipes ?","MV_CH0",;
	"N" ,1,0,1,"C","",;
	"", "","",;
	"MV_PAR15","Sim","Sim","Sim","",;
	"Não","Não","Não",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o relatório deverá exibir as equipes associadas (Grupo Superior)."},;
	{"Informe o relatório deverá exibir as equipes associadas (Grupo Superior)."},;
	{"Informe o relatório deverá exibir as equipes associadas (Grupo Superior)."},;
	"Informe o relatório deverá exibir as equipes associadas (Grupo Superior).")							
	
PutSx1("TMKR505","15","Exibe sub-equipes ?","Exibe sub-equipes ?","Exibe sub-equipes ?","MV_CH0",;
	"N" ,1,0,1,"C","",;
	"", "","",;
	"MV_PAR15","Sim","Sim","Sim","",;
	"Não","Não","Não",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o relatório deverá exibir as equipes associadas (Grupo Superior)."},;
	{"Informe o relatório deverá exibir as equipes associadas (Grupo Superior)."},;
	{"Informe o relatório deverá exibir as equipes associadas (Grupo Superior)."},;
	"Informe o relatório deverá exibir as equipes associadas (Grupo Superior).")	
	
PutSx1("TMKR507","13","Exibe sub-equipes ?","Exibe sub-equipes ?","Exibe sub-equipes ?","MV_CH0",;
	"N" ,1,0,1,"C","",;
	"", "","",;
	"MV_PAR13","Sim","Sim","Sim","",;
	"Não","Não","Não",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o relatório deverá exibir as equipes associadas (Grupo Superior)."},;
	{"Informe o relatório deverá exibir as equipes associadas (Grupo Superior)."},;
	{"Informe o relatório deverá exibir as equipes associadas (Grupo Superior)."},;
	"Informe o relatório deverá exibir as equipes associadas (Grupo Superior).") 
	
PutSx1("TMKR508","09","Exibe sub-equipes ?","Exibe sub-equipes ?","Exibe sub-equipes ?","MV_CH0",;
	"N" ,1,0,1,"C","",;
	"", "","",;
	"MV_PAR09","Sim","Sim","Sim","",;
	"Não","Não","Não",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o relatório deverá exibir as equipes associadas (Grupo Superior)."},;
	{"Informe o relatório deverá exibir as equipes associadas (Grupo Superior)."},;
	{"Informe o relatório deverá exibir as equipes associadas (Grupo Superior)."},;
	"Informe o relatório deverá exibir as equipes associadas (Grupo Superior).")
	
PutSx1("TMKR509","14","Exibe sub-equipes ?","Exibe sub-equipes ?","Exibe sub-equipes ?","MV_CH0",;
	"N" ,1,0,1,"C","",;
	"", "","",;
	"MV_PAR14","Sim","Sim","Sim","",;
	"Não","Não","Não",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o relatório deverá exibir as equipes associadas (Grupo Superior)."},;
	{"Informe o relatório deverá exibir as equipes associadas (Grupo Superior)."},;
	{"Informe o relatório deverá exibir as equipes associadas (Grupo Superior)."},;
	"Informe o relatório deverá exibir as equipes associadas (Grupo Superior).")	

PutSx1( "TMK069", "01","Ordem de servico de ?","Ordem de servico de ?","Ordem de servico de ?","MV_CH1","C" ,6,0,0,"G","","AB6","","","MV_PAR01","","","","","","","")
PutSx1( "TMK069", "02","Ordem de servico ate ?","Ordem de servico ate ?","Ordem de servico ate ?","MV_CH2","C" ,6,0,0,"G","","AB6","","","MV_PAR02","","","","","","","")


PutSx1("TMK510A","01","Do Chamado ?","Do Chamado ?","Do Chamado ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"", "","",;
	"MV_PAR01","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o código do chamado a ser pesquisado."},;
	{"Informe o código do chamado a ser pesquisado."},;
	{"Informe o código do chamado a ser pesquisado."},;
	"Informe o código do chamado a ser pesquisado.")
	
PutSx1("TMK510A","02","Ate o Chamado ?","Ate o Chamado ?","Ate o Chamado ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"", "","",;
	"MV_PAR02","","","","ZZZZZZ",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o código do chamado a ser pesquisado."},;
	{"Informe o código do chamado a ser pesquisado."},;
	{"Informe o código do chamado a ser pesquisado."},;
	"Informe o código do chamado a ser pesquisado.")	

/*PutSx1("TMK510A","03","Do Cliente ?","Do Cliente ?","Do Cliente ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"CLI", "","",;
	"MV_PAR03","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o código do Cliente a ser pesquisado."},;
	{"Informe o código do Cliente a ser pesquisado."},;
	{"Informe o código do Cliente a ser pesquisado."},;
	"Informe o código do Cliente a ser pesquisado.")	

PutSx1("TMK510A","04","Ate o Cliente ?","Ate o Cliente ?","Ate o Cliente ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"CLI", "","",;
	"MV_PAR04","","","","ZZZZZZ",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o código do Cliente a ser pesquisado."},;
	{"Informe o código do Cliente a ser pesquisado."},;
	{"Informe o código do Cliente a ser pesquisado."},;
	"Informe o código do Cliente a ser pesquisado.")	*/

PutSx1("TMK510A","03","Do Cliente ?","Do Cliente ?","Do Cliente ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"VSC", "","",;
	"MV_PAR03","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o código do Cliente a ser pesquisado."},;
	{"Informe o código do Cliente a ser pesquisado."},;
	{"Informe o código do Cliente a ser pesquisado."},;
	"Informe o código do Cliente a ser pesquisado.")	
	
PutSx1("TMK510A","04","Da Loja ?","Da Loja ?","Da Loja ?","MV_CH0",;
	"C" ,2,0,0,"G","",;
	"", "","",;
	"MV_PAR04","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o código da Loja ser pesquisado."},;
	{"Informe o código da Loja ser pesquisado."},;
	{"Informe o código da Loja ser pesquisado."},;
	"Informe o código da Loja ser pesquisado.")		

PutSx1("TMK510A","05","Ate o Cliente ?","Ate o Cliente ?","Ate o Cliente ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"VSC", "","",;
	"MV_PAR05","","","","ZZZZZZ",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o código do Cliente a ser pesquisado."},;
	{"Informe o código do Cliente a ser pesquisado."},;
	{"Informe o código do Cliente a ser pesquisado."},;
	"Informe o código do Cliente a ser pesquisado.")	
	
PutSx1("TMK510A","06","Ate a Loja ?","Ate a Loja ?","Ate a Loja ?","MV_CH0",;
	"C" ,2,0,0,"G","",;
	"", "","",;
	"MV_PAR06","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o código da Loja ser pesquisado."},;
	{"Informe o código da Loja ser pesquisado."},;
	{"Informe o código da Loja ser pesquisado."},;
	"Informe o código da Loja ser pesquisado.")			

PutSx1("TMK510A","07","De ?","De ?","De ?","MV_CH0",;
	"D" ,8,0,0,"G","",;
	"", "","",;
	"MV_PAR07","","","","'01/01/04'",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	"Informe a data a ser pesquisada.")	
	
PutSx1("TMK510A","08","Ate ?","Ate ?","Ate ?","MV_CH0",;
	"D" ,8,0,0,"G","",;
	"", "","",;
	"MV_PAR08","","","","'31/12/04'",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	"Informe a data a ser pesquisada.")		

PutSx1("TMK510A","09","Do Analista ?","Do Analista ?","Do Analista ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SU7", "","",;
	"MV_PAR09","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o analista a ser pesquisado.", " Opção disponível apenas para Usuários", " com Perfil Supervisor."},;
	{"Informe o analista a ser pesquisado.", " Opção disponível apenas para Usuários", " com Perfil Supervisor."},;
	{"Informe o analista a ser pesquisado.", " Opção disponível apenas para Usuários", " com Perfil Supervisor."},;
	"Informe o analista a ser pesquisado. Opção disponível apenas para Usuários com Perfil Supervisor.")		
	
PutSx1("TMK510A","10","Ate o Analista ?","Ate o Analista ?","Ate o Analista ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SU7", "","",;
	"MV_PAR10","","","","ZZZZZZ",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o analista a ser pesquisado.", " Opção disponível apenas para Usuários", " com Perfil Supervisor."},;
	{"Informe o analista a ser pesquisado.", " Opção disponível apenas para Usuários", " com Perfil Supervisor."},;
	{"Informe o analista a ser pesquisado.", " Opção disponível apenas para Usuários", " com Perfil Supervisor."},;
	"Informe o analista a ser pesquisado. Opção disponível apenas para Usuários com Perfil Supervisor.")			
	
PutSx1("TMK510A","11","Qtd chamados p/ pagina ?","Qtd chamados p/ pagina ?","Qtd chamados p/ pagina ?","MV_CH0",;
	"N" ,1,0,1,"C","",;
	"", "","",;
	"MV_PAR11","10","10","10","",;
	"20","20","20",;
	"40","40","40",;
	"","","",;
	"","","",;
	{"Informe a quantidade de chamados que sera visualizado por pagina."},;
	{"Informe a quantidade de chamados que sera visualizado por pagina."},;
	{"Informe a quantidade de chamados que sera visualizado por pagina."},;
	"Informe a quantidade de chamados que sera visualizado por pagina.") 
	
PutSx1("TMK510A","12","Status do Chamado ?","Status do Chamado ?","Status do Chamado ?","MV_CH0",;
	"N" ,1,0,1,"C","",;
	"", "","",;
	"MV_PAR12","Aberto/Pendente","Aberto/Pendente","Aberto/Pendente","",;
	"Em Aberto","Em Aberto","Em Aberto",;	
	"Pendente","Pendente","Pendente",;
	"","","",;
	"","","",;
	{"Informe qual status de chamado serão visualizados."},;
	{"Informe qual status de chamado serão visualizados."},;
	{"Informe qual status de chamado serão visualizados."},;
	"Informe qual status de chamado serão visualizados.")								


PutHelp("PTKUSUQNC",{"Não foi possivel criar a Ficha de não ","conformidade. ","Pariticipante não é Usuário do Módulo ","de Controle de Não Conformidades."},;
	{"Não foi possivel criar a Ficha de não ","conformidade. ","Pariticipante não é Usuário do Módulo ","de Controle de Não Conformidades."},;
	{"Não foi possivel criar a Ficha de não ","conformidade. ","Pariticipante não é Usuário do Módulo ","de Controle de Não Conformidades."},.F.)
                   

PutHelp("STKUSUQNC",{"Por favor, cadastrar o Participante   ", "como Usuário do Módulo de Controle de ", "Não Conformidades e tente novamente.  "},;
	{"Por favor, cadastrar o Participante   ", "como Usuário do Módulo de Controle de ", "Não Conformidades e tente novamente.  "},;
	{"Por favor, cadastrar o Participante   ", "como Usuário do Módulo de Controle de ", "Não Conformidades e tente novamente.  "},.F.)	
	

PutHelp("PTKNUSUQNC",{"Foi criada a Ficha de Não-Conformidade, ","porém o Responsavel pela Abertura ","da Ficha não pode ser informado."},;	 
	{"Foi criada a Ficha de Não-Conformidade, ","porém o Responsavel pela Abertura ","da Ficha não pode ser informado."},;	 
	{"Foi criada a Ficha de Não-Conformidade, ","porém o Responsavel pela Abertura ","da Ficha não pode ser informado."},.F.)
	
PutHelp("STKNUSUQNC",{"Por favor, cadastrar o Participante   ","associado ao Operador de Call Center ","como Usuário do Módulo de Controle de ","Não Conformidades."},;
	{"Por favor, cadastrar o Participante   ","associado ao Operador de Call Center ","como Usuário do Módulo de Controle de ","Não Conformidades."},;
	{"Por favor, cadastrar o Participante   ","associado ao Operador de Call Center ","como Usuário do Módulo de Controle de ","Não Conformidades."},.F.)		

PutHelp("PEXISTCONT",{"Este código já foi informado em outro ", "contato"},;	 
	{"Este código já foi informado em outro ", "contato"},;	 
	{"Este código já foi informado em outro ", "contato"},.F.)
	
PutHelp("SEXISTCONT",{"Informe outro código para este contato."},;
	{"Informe outro código para este contato."},;
	{"Informe outro código para este contato."},.F.)  
	
PutSx1("TMKR501","01","De ?","De ?","De ?","MV_CH0",;
	"D" ,8,0,0,"G","",;
	"", "","",;
	"MV_PAR01","","","","'31/12/04'",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	"Informe a data a ser pesquisada.")		

PutSx1("TMKR501","02","Ate ?","Ate ?","Ate ?","MV_CH0",;
	"D" ,8,0,0,"G","",;
	"", "","",;
	"MV_PAR02","","","","'31/12/04'",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	"Informe a data a ser pesquisada.")		
	
PutSx1("TMKR501","03","Indicador para interações ?","Indicador para interações ?","Indicador para interações ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SUT", "","",;
	"MV_PAR03","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o indicador utilizado para  ", "identificar as interacoes durante o   ", "chamado.               "},;
	{"Informe o indicador utilizado para  ", "identificar as interacoes durante o   ", "chamado.               "},;
	{"Informe o indicador utilizado para  ", "identificar as interacoes durante o   ", "chamado.               "},;
	"Informe o indicador utilizado para  ", "identificar as interacoes durante o   ", "chamado.               ")				
	
PutSx1("TMKR501","04","Do Grupo ?","Do Grupo ?","Do Grupo ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SU0", "","",;
	"MV_PAR04","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o grupo a ser pesquisado."},;
	{"Informe o grupo a ser pesquisado."},;
	{"Informe o grupo a ser pesquisado."},;
	"Informe o grupo a ser pesquisado." )		

PutSx1("TMKR501","05","Ate Grupo ?","Ate Grupo ?","Ate Grupo ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SU0", "","",;
	"MV_PAR05","","","","ZZZZZZ",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o grupo a ser pesquisado."},;
	{"Informe o grupo a ser pesquisado."},;
	{"Informe o grupo a ser pesquisado."},;
	"Informe o grupo a ser pesquisado. ")			
	
PutSx1("TMKR501","06","Do Analista ?","Do Analista ?","Do Analista ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SU7", "","",;
	"MV_PAR06","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o analista a ser pesquisado." },;
	{"Informe o analista a ser pesquisado." },;
	{"Informe o analista a ser pesquisado." },;
	"Informe o analista a ser pesquisado. ")		
	
PutSx1("TMKR501","07","Ate o Analista ?","Ate o Analista ?","Ate o Analista ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SU7", "","",;
	"MV_PAR07","","","","ZZZZZZ",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o analista a ser pesquisado."},;
	{"Informe o analista a ser pesquisado."},;
	{"Informe o analista a ser pesquisado."},;
	"Informe o analista a ser pesquisado. ")				
	
PutSx1("TMKR501","08","Tipo de relatorio ?","Tipo de relatorio ?","Tipo de relatorio ?","MV_CH0",;
	"N" ,1,0,1,"C","",;
	"", "","",;
	"MV_PAR08","Analitico","Analitico","Detailed","",;
	"Sintetico","Sintetico","Summarized",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o tipo de relatório. Analitico exibe um relatorio detalhado e Sintético exibe um relatorio apenas com os totais apurados."},;
	{"Informe o tipo de relatório. Analitico exibe um relatorio detalhado e Sintético exibe um relatorio apenas com os totais apurados."},;
	{"Informe o tipo de relatório. Analitico exibe um relatorio detalhado e Sintético exibe um relatorio apenas com os totais apurados."},;
	"Informe o tipo de relatório. Analitico exibe um relatorio detalhado e Sintético exibe um relatorio apenas com os totais apurados.")					
	
PutSx1("TMKR501","09","Agrupar por ?","Agrupar por ?","Agrupar por ?","MV_CH0",;
	"N" ,1,0,1,"C","",;
	"", "","",;
	"MV_PAR09","Chamado","Chamado","Chamado","",;
	"Analista","Analista","Analista",;
	"Equipe","Equipe","Equipe",;
	"Equipe/Analista","Equipe/Analista","Equipe/Analista",;
	"","","",;
	{"Informe o tipo de agrupamento a ser exibido. Disponivel apenas ao tipo Analitico."},;
	{"Informe o tipo de agrupamento a ser exibido. Disponivel apenas ao tipo Analitico."},;
	{"Informe o tipo de agrupamento a ser exibido. Disponivel apenas ao tipo Analitico."},;
	"Informe o tipo de agrupamento a ser exibido. Disponivel apenas ao tipo Analitico.")						
	
PutSx1("TMKR501","10","Número mínimo de interações ?","Número mínimo de interações ?","Número mínimo de interações ?","MV_CH0",;
	"N" ,3,0,0,"G","",;
	"", "","",;
	"MV_PAR10","","","","5",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o número máximo de interações para considerar um chamado solucionado no primeiro contato."},;
	{"Informe o número máximo de interações para considerar um chamado solucionado no primeiro contato."},;
	{"Informe o número máximo de interações para considerar um chamado solucionado no primeiro contato."},;
	"Informe o número máximo de interações para considerar um chamado solucionado no primeiro contato.")					
	
PutSx1("TMKR502","01","De ?","De ?","De ?","MV_CH0",;
	"D" ,8,0,0,"G","",;
	"", "","",;
	"MV_PAR01","","","","'31/12/04'",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	"Informe a data a ser pesquisada.")		

PutSx1("TMKR502","02","Ate ?","Ate ?","Ate ?","MV_CH0",;
	"D" ,8,0,0,"G","",;
	"", "","",;
	"MV_PAR02","","","","'31/12/04'",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	"Informe a data a ser pesquisada.")		
	
PutSx1("TMKR502","03","Indicador 1 ?","Indicador 1 ?","Indicador 1 ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SUT", "","",;
	"MV_PAR03","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o indicador utilizado para  ", "identificar as interacoes durante o   ", "chamado.               "},;
	{"Informe o indicador utilizado para  ", "identificar as interacoes durante o   ", "chamado.               "},;
	{"Informe o indicador utilizado para  ", "identificar as interacoes durante o   ", "chamado.               "},;
	"Informe o indicador utilizado para  ", "identificar as interacoes durante o   ", "chamado.               ")				
	
PutSx1("TMKR502","04","Indicador 2 ?","Indicador 2 ?","Indicador 2 ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SUT", "","",;
	"MV_PAR04","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o indicador utilizado para  ", "identificar as interacoes durante o   ", "chamado.               "},;
	{"Informe o indicador utilizado para  ", "identificar as interacoes durante o   ", "chamado.               "},;
	{"Informe o indicador utilizado para  ", "identificar as interacoes durante o   ", "chamado.               "},;
	"Informe o indicador utilizado para  ", "identificar as interacoes durante o   ", "chamado.               ")					
	
PutSx1("TMKR502","05","Do Grupo ?","Do Grupo ?","Do Grupo ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SU0", "","",;
	"MV_PAR05","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o grupo a ser pesquisado."},;
	{"Informe o grupo a ser pesquisado."},;
	{"Informe o grupo a ser pesquisado."},;
	"Informe o grupo a ser pesquisado." )		

PutSx1("TMKR502","06","Ate Grupo ?","Ate Grupo ?","Ate Grupo ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SU0", "","",;
	"MV_PAR06","","","","ZZZZZZ",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o grupo a ser pesquisado."},;
	{"Informe o grupo a ser pesquisado."},;
	{"Informe o grupo a ser pesquisado."},;
	"Informe o grupo a ser pesquisado. ")			
	
PutSx1("TMKR502","07","Do Analista ?","Do Analista ?","Do Analista ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SU7", "","",;
	"MV_PAR07","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o analista a ser pesquisado." },;
	{"Informe o analista a ser pesquisado." },;
	{"Informe o analista a ser pesquisado." },;
	"Informe o analista a ser pesquisado. ")		
	
PutSx1("TMKR502","08","Ate o Analista ?","Ate o Analista ?","Ate o Analista ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SU7", "","",;
	"MV_PAR08","","","","ZZZZZZ",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o analista a ser pesquisado."},;
	{"Informe o analista a ser pesquisado."},;
	{"Informe o analista a ser pesquisado."},;
	"Informe o analista a ser pesquisado. ")				
	
PutSx1("TMKR502","09","Tipo de relatorio ?","Tipo de relatorio ?","Tipo de relatorio ?","MV_CH0",;
	"N" ,1,0,1,"C","",;
	"", "","",;
	"MV_PAR09","Analitico","Analitico","Detailed","",;
	"Sintetico","Sintetico","Summarized",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o tipo de relatório. Analitico exibe um relatorio detalhado e Sintético exibe um relatorio apenas com os totais apurados."},;
	{"Informe o tipo de relatório. Analitico exibe um relatorio detalhado e Sintético exibe um relatorio apenas com os totais apurados."},;
	{"Informe o tipo de relatório. Analitico exibe um relatorio detalhado e Sintético exibe um relatorio apenas com os totais apurados."},;
	"Informe o tipo de relatório. Analitico exibe um relatorio detalhado e Sintético exibe um relatorio apenas com os totais apurados.")					
	
PutSx1("TMKR502","10","Agrupar por ?","Agrupar por ?","Agrupar por ?","MV_CH0",;
	"N" ,1,0,1,"C","",;
	"", "","",;
	"MV_PAR10","Chamado","Chamado","Chamado","",;
	"Analista","Analista","Analista",;
	"Equipe","Equipe","Equipe",;
	"Equipe/Analista","Equipe/Analista","Equipe/Analista",;
	"","","",;
	{"Informe o tipo de agrupamento a ser exibido. Disponivel apenas ao tipo Analitico."},;
	{"Informe o tipo de agrupamento a ser exibido. Disponivel apenas ao tipo Analitico."},;
	{"Informe o tipo de agrupamento a ser exibido. Disponivel apenas ao tipo Analitico."},;
	"Informe o tipo de agrupamento a ser exibido. Disponivel apenas ao tipo Analitico.")						
	
PutSx1("TMKR502","11","Exibir os chamados ?","Exibir os chamados ?","Exibir os chamados ?","MV_CH0",;
	"N" ,1,0,1,"C","",;
	"", "","",;
	"MV_PAR11","Indicador 1","Indicador 1","Indicador 1","",;
	"Indicador 2","Indicador 2","Indicador 2",;
	"Ambos","Ambos","Ambos",;
	"","","",;
	"","","",;
	{"Informe de qual indicador deverão ser exibidos no tipo de relatorio Analitico."},;
	{"Informe de qual indicador deverão ser exibidos no tipo de relatorio Analitico."},;
	{"Informe de qual indicador deverão ser exibidos no tipo de relatorio Analitico."},;
	"Informe de qual indicador deverão ser exibidos no tipo de relatorio Analitico.")	 
	
PutSx1("TMKR502","12","Status do Chamado ?","Status do Chamado ?","Status do Chamado ?","MV_CH0",;
	"N" ,1,0,1,"C","",;
	"", "","",;
	"MV_PAR12","Em Aberto","Em Aberto","Em Aberto","",;
	"Pendente","Pendente","Pendente",;
	"Encerrado","Encerrado","Encerrado",;
	"Todos","Todos","Todos",;
	"","","",;
	{"Informe qual status do chamado será exibido no relatório."},;
	{"Informe qual status do chamado será exibido no relatório."},;
	{"Informe qual status do chamado será exibido no relatório."},;
	"Informe qual status do chamado será exibido no relatório.")								

PutHelp("PENCERRAHD",{"O chamado está encerrado.             "},;	 
	{"O chamado está encerrado.             "},;	 
	{"O chamado está encerrado.             "},.F.)
	
PutHelp("SENCERRAHD",{"Inclua uma novo chamado para registrar ", "o atendimento."},;
	{"Inclua uma novo chamado para registrar ", "o atendimento."},;
	{"Inclua uma novo chamado para registrar ", "o atendimento."},.F.)  	

PutSx1("TMKR503","01","De ?","De ?","De ?","MV_CH0",;
	"D" ,8,0,0,"G","",;
	"", "","",;
	"MV_PAR01","","","","'31/12/04'",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	"Informe a data a ser pesquisada.")		

PutSx1("TMKR503","02","Ate ?","Ate ?","Ate ?","MV_CH0",;
	"D" ,8,0,0,"G","",;
	"", "","",;
	"MV_PAR02","","","","'31/12/04'",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	"Informe a data a ser pesquisada.")		

PutSx1("TMKR503","03","Do Produto ?","Do Produto?","Do Produto?","MV_CH0",;
	"C" ,15,0,0,"G","",;
	"SB1", "","",;
	"MV_PAR03","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o Produto a ser pesquisado.", " ", " "},;
	{"Informe o Produtoa ser pesquisado.", " ", " "},;
	{"Informe o Produto a ser pesquisado.", " ", " "},;
	"Informe o Produto a ser pesquisado. ")		
	
PutSx1("TMKR503","04","Ate o Produto?","Ate o Produto?","Ate o Produto?","MV_CH0",;
	"C" ,15,0,0,"G","",;
	"SU7", "","",;
	"MV_PAR04","","","","ZZZZZZ",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o Produto a ser pesquisado.", " ", " "},;
	{"Informe o Produto a ser pesquisado.", " ", " "},;
	{"Informe o Produto a ser pesquisado.", " ", " "},;
	"Informe o Produto a ser pesquisado. ")			

PutSx1("TMKR503","05","Do Grupo ?","Do Grupo ?","Do Grupo ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SU0", "","",;
	"MV_PAR05","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o grupo a ser pesquisado."},;
	{"Informe o grupo a ser pesquisado."},;
	{"Informe o grupo a ser pesquisado."},;
	"Informe o grupo a ser pesquisado." )		

PutSx1("TMKR503","06","Ate Grupo ?","Ate Grupo ?","Ate Grupo ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SU0", "","",;
	"MV_PAR06","","","","ZZZZZZ",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o grupo a ser pesquisado."},;
	{"Informe o grupo a ser pesquisado."},;
	{"Informe o grupo a ser pesquisado."},;
	"Informe o grupo a ser pesquisado. ")			


PutSx1("TMKR503","07","Do Analista ?","Do Analista ?","Do Analista ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SU7", "","",;
	"MV_PAR07","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o analista a ser pesquisado." },;
	{"Informe o analista a ser pesquisado." },;
	{"Informe o analista a ser pesquisado." },;
	"Informe o analista a ser pesquisado. ")		
	
PutSx1("TMKR503","08","Ate o Analista ?","Ate o Analista ?","Ate o Analista ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SU7", "","",;
	"MV_PAR08","","","","ZZZZZZ",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o analista a ser pesquisado."},;
	{"Informe o analista a ser pesquisado."},;
	{"Informe o analista a ser pesquisado."},;
	"Informe o analista a ser pesquisado. ")				

PutSx1("TMKR503","09","Tipo de relatorio ?","Tipo de relatorio ?","Tipo de relatorio ?","MV_CH0",;
	"N" ,1,0,1,"C","",;
	"", "","",;
	"MV_PAR09","Analitico","Analitico","Detailed","",;
	"Sintetico","Sintetico","Summarized",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o tipo de relatório. Analitico exibe um relatorio detalhado e Sintético exibe um relatorio apenas com os totais apurados."},;
	{"Informe o tipo de relatório. Analitico exibe um relatorio detalhado e Sintético exibe um relatorio apenas com os totais apurados."},;
	{"Informe o tipo de relatório. Analitico exibe um relatorio detalhado e Sintético exibe um relatorio apenas com os totais apurados."},;
	"Informe o tipo de relatório. Analitico exibe um relatorio detalhado e Sintético exibe um relatorio apenas com os totais apurados.")					

PutSx1("TMKR503","10","Status do Chamado ?","Status do Chamado ?","Status do Chamado ?","MV_CH0",;
	"N" ,1,0,1,"C","",;
	"", "","",;
	"MV_PAR10","Em Aberto","Em Aberto","Em Aberto","",;
	"Pendente","Pendente","Pendente",;
	"Encerrado","Encerrado","Encerrado",;
	"Todos","Todos","Todos",;
	"","","",;
	{"Informe qual status do chamado será exibido no relatório."},;
	{"Informe qual status do chamado será exibido no relatório."},;
	{"Informe qual status do chamado será exibido no relatório."},;
	"Informe qual status do chamado será exibido no relatório.")								


PutSx1("TMKR503","11","Do Cliente ?","Do Cliente ?","Do Cliente ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"VSC", "","",;
	"MV_PAR11","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o código do Cliente a ser pesquisado."},;
	{"Informe o código do Cliente a ser pesquisado."},;
	{"Informe o código do Cliente a ser pesquisado."},;
	"Informe o código do Cliente a ser pesquisado.")	
	
PutSx1("TMKR503","12","Da Loja ?","Da Loja ?","Da Loja ?","MV_CH0",;
	"C" ,2,0,0,"G","",;
	"", "","",;
	"MV_PAR12","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o código da Loja ser pesquisado."},;
	{"Informe o código da Loja ser pesquisado."},;
	{"Informe o código da Loja ser pesquisado."},;
	"Informe o código da Loja ser pesquisado.")		

PutSx1("TMKR503","13","Ate o Cliente ?","Ate o Cliente ?","Ate o Cliente ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"VSC", "","",;
	"MV_PAR13","","","","ZZZZZZ",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o código do Cliente a ser pesquisado."},;
	{"Informe o código do Cliente a ser pesquisado."},;
	{"Informe o código do Cliente a ser pesquisado."},;
	"Informe o código do Cliente a ser pesquisado.")	
	
PutSx1("TMKR503","14","Ate a Loja ?","Ate a Loja ?","Ate a Loja ?","MV_CH0",;
	"C" ,2,0,0,"G","",;
	"", "","",;
	"MV_PAR14","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o código da Loja ser pesquisado."},;
	{"Informe o código da Loja ser pesquisado."},;
	{"Informe o código da Loja ser pesquisado."},;
	"Informe o código da Loja ser pesquisado.")			
	
PutSx1("TMKR504","01","De ?","De ?","De ?","MV_CH0",;
	"D" ,8,0,0,"G","",;
	"", "","",;
	"MV_PAR01","","","","'31/12/04'",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	"Informe a data a ser pesquisada.")		

PutSx1("TMKR504","02","Ate ?","Ate ?","Ate ?","MV_CH0",;
	"D" ,8,0,0,"G","",;
	"", "","",;
	"MV_PAR02","","","","'31/12/04'",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	"Informe a data a ser pesquisada.")		

PutSx1("TMKR504","03","Do Produto ?","Do Produto?","Do Produto?","MV_CH0",;
	"C" ,15,0,0,"G","",;
	"SB1", "","",;
	"MV_PAR03","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o Produto a ser pesquisado.", " ", " "},;
	{"Informe o Produtoa ser pesquisado.", " ", " "},;
	{"Informe o Produto a ser pesquisado.", " ", " "},;
	"Informe o Produto a ser pesquisado. ")		
	
PutSx1("TMKR504","04","Ate o Produto?","Ate o Produto?","Ate o Produto?","MV_CH0",;
	"C" ,15,0,0,"G","",;
	"SU7", "","",;
	"MV_PAR04","","","","ZZZZZZ",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o Produto a ser pesquisado.", " ", " "},;
	{"Informe o Produto a ser pesquisado.", " ", " "},;
	{"Informe o Produto a ser pesquisado.", " ", " "},;
	"Informe o Produto a ser pesquisado. ")			

PutSx1("TMKR504","05","Do Grupo ?","Do Grupo ?","Do Grupo ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SU0", "","",;
	"MV_PAR05","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o grupo a ser pesquisado."},;
	{"Informe o grupo a ser pesquisado."},;
	{"Informe o grupo a ser pesquisado."},;
	"Informe o grupo a ser pesquisado." )		

PutSx1("TMKR504","06","Ate Grupo ?","Ate Grupo ?","Ate Grupo ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SU0", "","",;
	"MV_PAR06","","","","ZZZZZZ",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o grupo a ser pesquisado."},;
	{"Informe o grupo a ser pesquisado."},;
	{"Informe o grupo a ser pesquisado."},;
	"Informe o grupo a ser pesquisado. ")			


PutSx1("TMKR504","07","Do Analista ?","Do Analista ?","Do Analista ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SU7", "","",;
	"MV_PAR07","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o analista a ser pesquisado." },;
	{"Informe o analista a ser pesquisado." },;
	{"Informe o analista a ser pesquisado." },;
	"Informe o analista a ser pesquisado. ")		
	
PutSx1("TMKR504","08","Ate o Analista ?","Ate o Analista ?","Ate o Analista ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SU7", "","",;
	"MV_PAR08","","","","ZZZZZZ",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o analista a ser pesquisado."},;
	{"Informe o analista a ser pesquisado."},;
	{"Informe o analista a ser pesquisado."},;
	"Informe o analista a ser pesquisado. ")				

PutSx1("TMKR504","09","Tipo de relatorio ?","Tipo de relatorio ?","Tipo de relatorio ?","MV_CH0",;
	"N" ,1,0,1,"C","",;
	"", "","",;
	"MV_PAR09","Analitico","Analitico","Detailed","",;
	"Sintetico","Sintetico","Summarized",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o tipo de relatório. Analitico exibe um relatorio detalhado e Sintético exibe um relatorio apenas com os totais apurados."},;
	{"Informe o tipo de relatório. Analitico exibe um relatorio detalhado e Sintético exibe um relatorio apenas com os totais apurados."},;
	{"Informe o tipo de relatório. Analitico exibe um relatorio detalhado e Sintético exibe um relatorio apenas com os totais apurados."},;
	"Informe o tipo de relatório. Analitico exibe um relatorio detalhado e Sintético exibe um relatorio apenas com os totais apurados.")					


PutSx1("TMKR504","10","Do Cliente ?","Do Cliente ?","Do Cliente ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"VSC", "","",;
	"MV_PAR10","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o código do Cliente a ser pesquisado."},;
	{"Informe o código do Cliente a ser pesquisado."},;
	{"Informe o código do Cliente a ser pesquisado."},;
	"Informe o código do Cliente a ser pesquisado.")	
	
PutSx1("TMKR504","11","Da Loja ?","Da Loja ?","Da Loja ?","MV_CH0",;
	"C" ,2,0,0,"G","",;
	"", "","",;
	"MV_PAR11","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o código da Loja ser pesquisado."},;
	{"Informe o código da Loja ser pesquisado."},;
	{"Informe o código da Loja ser pesquisado."},;
	"Informe o código da Loja ser pesquisado.")		

PutSx1("TMKR504","12","Ate o Cliente ?","Ate o Cliente ?","Ate o Cliente ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"VSC", "","",;
	"MV_PAR12","","","","ZZZZZZ",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o código do Cliente a ser pesquisado."},;
	{"Informe o código do Cliente a ser pesquisado."},;
	{"Informe o código do Cliente a ser pesquisado."},;
	"Informe o código do Cliente a ser pesquisado.")	
	
PutSx1("TMKR504","13","Ate a Loja ?","Ate a Loja ?","Ate a Loja ?","MV_CH0",;
	"C" ,2,0,0,"G","",;
	"", "","",;
	"MV_PAR13","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o código da Loja ser pesquisado."},;
	{"Informe o código da Loja ser pesquisado."},;
	{"Informe o código da Loja ser pesquisado."},;
	"Informe o código da Loja ser pesquisado.")				

PutSx1("TMKR504","14","Indicador para Transferencias ?","Indicador para Transferencias ?","Indicador para Transferencias ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SUT", "","",;
	"MV_PAR14","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o indicador utilizado para  ", "identificar as transferencias durante o   ", "chamado.               "},;
	{"Informe o indicador utilizado para  ", "identificar as transferencias durante o   ", "chamado.               "},;
	{"Informe o indicador utilizado para  ", "identificar as transferencias durante o   ", "chamado.               "},;
	"Informe o indicador utilizado para  ", "identificar as transferencias durante o   ", "chamado.               ")				


PutSx1("TMK510H","01","De ?","De ?","De ?","MV_CH0",;
	"D" ,8,0,0,"G","",;
	"", "","",;
	"MV_PAR01","","","","'31/12/04'",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	"Informe a data a ser pesquisada.")		

PutSx1("TMK510H","02","Ate ?","Ate ?","Ate ?","MV_CH0",;
	"D" ,8,0,0,"G","",;
	"", "","",;
	"MV_PAR02","","","","'31/12/04'",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	"Informe a data a ser pesquisada.")		


PutSx1("TMK510H","03","Do Chamado ?","Do Chamado ?","Do Chamado ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"", "","",;
	"MV_PAR03","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o código do chamado a ser pesquisado."},;
	{"Informe o código do chamado a ser pesquisado."},;
	{"Informe o código do chamado a ser pesquisado."},;
	"Informe o código do chamado a ser pesquisado.")
	
PutSx1("TMK510H","04","Ate o Chamado ?","Ate o Chamado ?","Ate o Chamado ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"", "","",;
	"MV_PAR04","","","","ZZZZZZ",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o código do chamado a ser pesquisado."},;
	{"Informe o código do chamado a ser pesquisado."},;
	{"Informe o código do chamado a ser pesquisado."},;
	"Informe o código do chamado a ser pesquisado.")	


PutSx1("TMK510H","05","Status do Chamado ?","Status do Chamado ?","Status do Chamado ?","MV_CH0",;
	"N" ,1,0,1,"C","",;
	"", "","",;
	"MV_PAR05","Em Aberto","Em Aberto","Em Aberto","",;
	"Pendente","Pendente","Pendente",;
	"Encerrado","Encerrado","Encerrado",;
	"Todos","Todos","Todos",;
	"","","",;
	{"Informe qual status do chamado será exibido no relatório."},;
	{"Informe qual status do chamado será exibido no relatório."},;
	{"Informe qual status do chamado será exibido no relatório."},;
	"Informe qual status do chamado será exibido no relatório.")								

PutSx1("TMK510H","06","Exibir histórico de ?","Exibir histórico de ?","Exibir histórico de ?","MV_CH0",;
	"N" ,1,0,1,"C","",;
	"", "","",;
	"MV_PAR06","Contato","Contato","Contato","",;
	"Entidade","Entidade","Entidade",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe qual histórico será exibido pela consulta."},;
	{"Informe qual histórico será exibido pela consulta."},;
	{"Informe qual histórico será exibido pela consulta."},;
	"Informe qual histórico será exibido pela consulta.")

PutSx1("TMK510C","01","De ?","De ?","De ?","MV_CH0",;
	"D" ,8,0,0,"G","",;
	"", "","",;
	"MV_PAR01","","","","'31/12/04'",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	"Informe a data a ser pesquisada.")		

PutSx1("TMK510C","02","Ate ?","Ate ?","Ate ?","MV_CH0",;
	"D" ,8,0,0,"G","",;
	"", "","",;
	"MV_PAR02","","","","'31/12/04'",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	"Informe a data a ser pesquisada.")		


PutSx1("TMK510C","03","Do Chamado ?","Do Chamado ?","Do Chamado ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"", "","",;
	"MV_PAR03","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o código do chamado a ser pesquisado."},;
	{"Informe o código do chamado a ser pesquisado."},;
	{"Informe o código do chamado a ser pesquisado."},;
	"Informe o código do chamado a ser pesquisado.")
	
PutSx1("TMK510C","04","Ate o Chamado ?","Ate o Chamado ?","Ate o Chamado ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"", "","",;
	"MV_PAR04","","","","ZZZZZZ",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o código do chamado a ser pesquisado."},;
	{"Informe o código do chamado a ser pesquisado."},;
	{"Informe o código do chamado a ser pesquisado."},;
	"Informe o código do chamado a ser pesquisado.")	

/*PutSx1("TMK510C","05","Do Produto ?","Do Produto?","Do Produto?","MV_CH0",;
	"C" ,15,0,0,"G","",;
	"SB1", "","",;
	"MV_PAR05","","","","M->ADE_CODSB1",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o Produto a ser pesquisado.", " ", " "},;
	{"Informe o Produtoa ser pesquisado.", " ", " "},;
	{"Informe o Produto a ser pesquisado.", " ", " "},;
	"Informe o Produto a ser pesquisado. ")		
	
PutSx1("TMK510C","06","Ate o Produto?","Ate o Produto?","Ate o Produto?","MV_CH0",;
	"C" ,15,0,0,"G","",;
	"SU7", "","",;
	"MV_PAR06","","","","M->ADE_CODSB1",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o Produto a ser pesquisado.", " ", " "},;
	{"Informe o Produto a ser pesquisado.", " ", " "},;
	{"Informe o Produto a ser pesquisado.", " ", " "},;
	"Informe o Produto a ser pesquisado. ")			*/

/*PutSx1("TMK510C","07","Palavras Chave","Palavras Chave","Palavras Chave","MV_CH0",;
	"C" ,99,0,0,"G","",;
	"SU7", "","",;
	"MV_PAR07","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe palavras chave para auxiliar na procura de chamados semelhantes.", " ", " "},;
	{"Informe palavras chave para auxiliar na procura de chamados semelhantes.", " ", " "},;
	{"Informe palavras chave para auxiliar na procura de chamados semelhantes.", " ", " "},;
	"Informe palavras chave para auxiliar na procura de chamados semelhantes.")	*/

PutSx1("TMK510C","05","Status do Chamado ?","Status do Chamado ?","Status do Chamado ?","MV_CH0",;
	"N" ,1,0,1,"C","",;
	"", "","",;
	"MV_PAR05","Em Aberto","Em Aberto","Em Aberto","",;
	"Pendente","Pendente","Pendente",;
	"Encerrado","Encerrado","Encerrado",;
	"Todos","Todos","Todos",;
	"","","",;
	{"Informe qual status do chamado será exibido no relatório."},;
	{"Informe qual status do chamado será exibido no relatório."},;
	{"Informe qual status do chamado será exibido no relatório."},;
	"Informe qual status do chamado será exibido no relatório.")								

PutSx1("TMKR505","01","De ?","De ?","De ?","MV_CH0",;
	"D" ,8,0,0,"G","",;
	"", "","",;
	"MV_PAR01","","","","'31/12/04'",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	"Informe a data a ser pesquisada.")		

PutSx1("TMKR505","02","Ate ?","Ate ?","Ate ?","MV_CH0",;
	"D" ,8,0,0,"G","",;
	"", "","",;
	"MV_PAR02","","","","'31/12/04'",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	"Informe a data a ser pesquisada.")		

PutSx1("TMKR505","03","Do Produto ?","Do Produto?","Do Produto?","MV_CH0",;
	"C" ,15,0,0,"G","",;
	"SB1", "","",;
	"MV_PAR03","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o Produto a ser pesquisado.", " ", " "},;
	{"Informe o Produtoa ser pesquisado.", " ", " "},;
	{"Informe o Produto a ser pesquisado.", " ", " "},;
	"Informe o Produto a ser pesquisado. ")		
	
PutSx1("TMKR505","04","Ate o Produto?","Ate o Produto?","Ate o Produto?","MV_CH0",;
	"C" ,15,0,0,"G","",;
	"SU7", "","",;
	"MV_PAR04","","","","ZZZZZZ",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o Produto a ser pesquisado.", " ", " "},;
	{"Informe o Produto a ser pesquisado.", " ", " "},;
	{"Informe o Produto a ser pesquisado.", " ", " "},;
	"Informe o Produto a ser pesquisado. ")			

PutSx1("TMKR505","05","Do Grupo ?","Do Grupo ?","Do Grupo ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SU0", "","",;
	"MV_PAR05","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o grupo a ser pesquisado."},;
	{"Informe o grupo a ser pesquisado."},;
	{"Informe o grupo a ser pesquisado."},;
	"Informe o grupo a ser pesquisado." )		

PutSx1("TMKR505","06","Ate Grupo ?","Ate Grupo ?","Ate Grupo ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SU0", "","",;
	"MV_PAR06","","","","ZZZZZZ",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o grupo a ser pesquisado."},;
	{"Informe o grupo a ser pesquisado."},;
	{"Informe o grupo a ser pesquisado."},;
	"Informe o grupo a ser pesquisado. ")			


PutSx1("TMKR505","07","Do Analista ?","Do Analista ?","Do Analista ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SU7", "","",;
	"MV_PAR07","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o analista a ser pesquisado." },;
	{"Informe o analista a ser pesquisado." },;
	{"Informe o analista a ser pesquisado." },;
	"Informe o analista a ser pesquisado. ")		
	
PutSx1("TMKR505","08","Ate o Analista ?","Ate o Analista ?","Ate o Analista ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SU7", "","",;
	"MV_PAR08","","","","ZZZZZZ",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o analista a ser pesquisado."},;
	{"Informe o analista a ser pesquisado."},;
	{"Informe o analista a ser pesquisado."},;
	"Informe o analista a ser pesquisado. ")				

PutSx1("TMKR505","09","Tipo de relatorio ?","Tipo de relatorio ?","Tipo de relatorio ?","MV_CH0",;
	"N" ,1,0,1,"C","",;
	"", "","",;
	"MV_PAR09","Analitico","Analitico","Detailed","",;
	"Sintetico","Sintetico","Summarized",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o tipo de relatório. Analitico exibe um relatorio detalhado e Sintético exibe um relatorio apenas com os totais apurados."},;
	{"Informe o tipo de relatório. Analitico exibe um relatorio detalhado e Sintético exibe um relatorio apenas com os totais apurados."},;
	{"Informe o tipo de relatório. Analitico exibe um relatorio detalhado e Sintético exibe um relatorio apenas com os totais apurados."},;
	"Informe o tipo de relatório. Analitico exibe um relatorio detalhado e Sintético exibe um relatorio apenas com os totais apurados.")					


PutSx1("TMKR505","10","Do Cliente ?","Do Cliente ?","Do Cliente ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"VSC", "","",;
	"MV_PAR10","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o código do Cliente a ser pesquisado."},;
	{"Informe o código do Cliente a ser pesquisado."},;
	{"Informe o código do Cliente a ser pesquisado."},;
	"Informe o código do Cliente a ser pesquisado.")	
	
PutSx1("TMKR505","11","Da Loja ?","Da Loja ?","Da Loja ?","MV_CH0",;
	"C" ,2,0,0,"G","",;
	"", "","",;
	"MV_PAR11","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o código da Loja ser pesquisado."},;
	{"Informe o código da Loja ser pesquisado."},;
	{"Informe o código da Loja ser pesquisado."},;
	"Informe o código da Loja ser pesquisado.")		

PutSx1("TMKR505","12","Ate o Cliente ?","Ate o Cliente ?","Ate o Cliente ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"VSC", "","",;
	"MV_PAR12","","","","ZZZZZZ",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o código do Cliente a ser pesquisado."},;
	{"Informe o código do Cliente a ser pesquisado."},;
	{"Informe o código do Cliente a ser pesquisado."},;
	"Informe o código do Cliente a ser pesquisado.")	
	
PutSx1("TMKR505","13","Ate a Loja ?","Ate a Loja ?","Ate a Loja ?","MV_CH0",;
	"C" ,2,0,0,"G","",;
	"", "","",;
	"MV_PAR13","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o código da Loja ser pesquisado."},;
	{"Informe o código da Loja ser pesquisado."},;
	{"Informe o código da Loja ser pesquisado."},;
	"Informe o código da Loja ser pesquisado.")				

PutSx1("TMKR505","14","Indicador para Transferencias ?","Indicador para Transferencias ?","Indicador para Transferencias ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SUT", "","",;
	"MV_PAR14","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o indicador utilizado para  ", "identificar as transferencias durante o   ", "chamado.               "},;
	{"Informe o indicador utilizado para  ", "identificar as transferencias durante o   ", "chamado.               "},;
	{"Informe o indicador utilizado para  ", "identificar as transferencias durante o   ", "chamado.               "},;
	"Informe o indicador utilizado para  ", "identificar as transferencias durante o   ", "chamado.               ")				

PutSx1(	"TMKR507"	, "01"		, "De ?"	, "De ?"		,;
		"De ?"		, "MV_CH0"	, "D"		, 8				,;
		0			, 0			, "G"		, ""			,;
		""			, ""		, ""		, "MV_PAR01"	,;
		""			, ""		, ""		, ""			,;
		""			, ""		, ""		, ""			,;
		""			, ""		, ""		, ""			,;
		""			, ""		, ""		, ""			,;
		{".TMKR50701."},;
		{".TMKR50701."},;
		{".TMKR50701."},;
		"Informe a data a ser pesquisada.")

PutSx1(	"TMKR507"	, "02"		, "Ate ?"	, "Ate ?"			,;
		"Ate ?"		, "MV_CH0"	, "D"		, 8					,;
		0			, 0			, "G"		, ""				,;
		""			, ""		, ""		, "MV_PAR02"		,;
		""			, ""		, ""		, ""				,;
		""			, ""		, ""		, ""				,;
		""			, ""		, ""		, ""				,;
		""			, ""		, ""		, ""				,;
		{".TMKR50702."},;
		{".TMKR50702."},;
		{".TMKR50702."},;
		"Informe a data a ser pesquisada.")		
		
PutSx1(	"TMKR507"		, "03"		, "Da equipe ?"	, "Da equipe ?"		,;
		"Da equipe ?"	, "MV_CH0"	, "C"			, 2					,;
		0				, 0			, "G"			, ""				,;
		"SU0"			, ""		, ""			, "MV_PAR03"		,;
		""				, ""		, ""			, ""				,;
		""				, ""		, ""			, ""				,;
		""				, ""		, ""			, ""				,;
		""				, ""		, ""			, ""				,;
		{".TMKR50703."},;           	
		{".TMKR50703."},;
		{".TMKR50703."},;
		"Informe a equipe a ser pesquisada.")				

PutSx1(	"TMKR507"			, "04"		, "Ate a equipe ?"	, "Ate a equipe ?"	,;
		"Ate a equipe ?"	, "MV_CH0"	, "C"				, 2					,;
		0					, 0			, "G"				, ""				,;
		"SU0"				, ""		, ""				, "MV_PAR04"		,;
		""					, ""		, ""				, ""				,;
		""					, ""		, ""				, ""				,;
		""					, ""		, ""				, ""				,;
		""					, ""		, ""				, ""				,;
		{".TMKR50704."},;
		{".TMKR50704."},;
		{".TMKR50704."},;
		"Informe a equipe a ser pesquisada.")						
		
PutSx1(	"TMKR507"		, "05"		, "Do cliente ?"	, "Do cliente ?"	,;
		"Do cliente ?"	, "MV_CH0"	, "C"		  		, 6					,;
		0				, 0			, "G"				, ""				,;
		"SA1"			, ""		, ""				, "MV_PAR05"		,;
		""				, ""		, ""				, ""				,;
		""				, ""		, ""				, ""				,;
		""				, ""		, ""				, ""				,;
		""				, ""		, ""				, ""				,;
		{".TMKR50705."},;
		{".TMKR50705."},;
		{".TMKR50705."},;
		"Informe o cliente a ser pesquisado.")								
		
PutSx1(	"TMKR507"		, "06"		, "Da loja ?"		, "Da loja ?"		,;
		"Da loja ?"		, "MV_CH0"	, "C"				, 2					,;
		0				, 0			, "G"				, ""				,;
		""				, ""		, ""				, "MV_PAR06"		,;
		""				, ""		, ""				, ""				,;
		""				, ""		, ""				, ""				,;
		""				, ""		, ""				, ""				,;
		""				, ""		, ""				, ""				,;
		{".TMKR50706."},;
		{".TMKR50706."},;
		{".TMKR50706."},;
		"Informe a loja a ser pesquisado.")
		
PutSx1(	"TMKR507"			, "07"		, "Ate o cliente ?"	, "Ate o cliente ?"	,;
		"Ate o cliente ?"	, "MV_CH0"	, "C"				, 6					,;
		0					, 0			, "G"				, ""				,;
		"SA1"				, ""		, ""				, "MV_PAR07"		,;
		""					, ""		, ""				, ""				,;
		""					, ""		, ""				, ""				,;
		""					, ""		, ""				, ""				,;
		""					, ""		, ""				, ""				,;
		{".TMKR50707."},;
		{".TMKR50707."},;
		{".TMKR50707."},;
		"Informe o cliente a ser pesquisado.")		
		
PutSx1(	"TMKR507"		, "08"		, "Ate a loja ?"	, "Ate a loja ?"	,;
		"Ate a loja ?"	, "MV_CH0"	, "C"		  		, 2					,;
		0				, 0			, "G"		  		, ""				,;
		""		   		, ""		, ""		  		, "MV_PAR08"		,;
		""				, ""		, ""		  		, ""				,;	
		""				, ""		, ""		  		, ""				,;	
		""				, ""		, ""		  		, ""				,;
		""				, ""		, ""		  		, ""				,;
		{".TMKR50708."},;
		{".TMKR50708."},;
		{".TMKR50708."},;
		"Informe a loja a ser pesquisada.")

PutSx1(	"TMKR507"		, "09"		, "Do produto ?"	, "Do produto ?"	,;
		"Do produto ?"	, "MV_CH0"	, "C"		   		, 15		   		,;
		0				, 0			, "G"				, ""		   		,;
		"SB1"			, ""		, ""				, "MV_PAR09"  		,;
		""				, ""		, ""				, ""		  		,;
		""				, ""		, ""				, ""		  		,;
		""				, ""		, ""				, ""		  		,;
		""				, ""		, ""				, ""		  		,;
		{".TMKR50709."},;
		{".TMKR50709."},;
		{".TMKR50709."},;
		"Informe o produto a ser pesquisado.")						
		
PutSx1(	"TMKR507"			, "10"		, "Ate o produto ?"	, "Ate o produto ?"	,;
		"Ate o produto ?"	, "MV_CH0"	, "C"				, 15				,;
		0					, 0			, "G"				, ""				,;
		"SB1"				, ""		, ""				, "MV_PAR10"		,;
		""					, ""		, ""				, ""				,;
		""					, ""		, ""				, ""				,;
		""					, ""		, ""				, ""				,;
		""					, ""		, ""				, ""				,;
		{".TMKR50710."},;
		{".TMKR50710."},;
		{".TMKR50710."},;
		"Informe o produto a ser pesquisado.")	
		
/*PutSx1(	"TMKR507"			, "11"					, "Quebra ?"		, "Quebra ?"	,;
		"Quebra ?" 			, "MV_CH0"				, "N"				, 15			,;
		0					, 1						, "C"				, ""			,;
		""					, ""					, ""				, "MV_PAR11"	,;
		"Cliente/Area"		, "Cliente/Area"		, "Cliente/Area"	, ""			,;
		"Area/Cliente"		, "Area/Cliente"		, "Area/Cliente"	,; //""			,;
		"Cliente/Produto"	, "Cliente/Produto"		, "Cliente/Produto"	,;// ""			,;
		""					, ""					, ""				,;// ""			,;
		{".TMKR50711."},;
		{".TMKR50711."},;
		{".TMKR50711."},;
		"Quebra utilizada para dividir o relatório.")*/
		
PutSx1("TMKR507","11","Quebra ?","Quebra ?","Quebra ?","MV_CH0",;
	"N" ,1,0,1,"C","",;
	"", "","",;
	"MV_PAR11","Cliente/Area","Cliente/Area","Cliente/Area","",;
	"Area/Cliente","Area/Cliente","Area/Cliente",;
	"Cliente/Produto","Cliente/Produto","Cliente/Produto",;
	"","","",;
	"","","",;
	{".TMKR50711."},;
	{".TMKR50711."},;
	{".TMKR50711."},;
	"Quebra utilizada para dividir o relatório.")		
		
PutSx1(	"TMKR507"				, "12"			, "Tipo de Relatorio ?"	, "Tipo de Relatorio ?"	,;
		"Tipo de Relatorio ?"	, "MV_CH0"		, "N"					, 1 					,;
		0						, 1				, "C" 					, ""					,;
		""						, ""			, ""					, "MV_PAR12"			,;
		"Sintetico"				, "Sintetico"	, "Sintetico"			, ""					,;
		"Analitico"				, "Analitico"	, "Analitico"			, ""					,;
		""						, ""			, ""					, ""					,;
		""						, ""			, ""					, ""					,;
		{".TMKR50712."},;
		{".TMKR50712."},;
		{".TMKR50712."},;
		"Informe o tipo de relatório.")					

/*----------------------------------------------------------------------------------------------------*/
	
PutSx1(	"TMKR508"	, "01"		, "De ?"	, "De ?"		,;
		"De ?"		, "MV_CH0"	, "D"		, 8				,;
		0			, 0			, "G"		, ""			,;
		""			, ""		, ""		, "MV_PAR01"	,;
		""			, ""		, ""		, ""			,;
		""			, ""		, ""		, ""			,;
		""			, ""		, ""		, ""			,;
		""			, ""		, ""		, ""			,;
		{".TMKR50801."},;
		{".TMKR50801."},;
		{".TMKR50801."},;
		"Informe a data a ser pesquisada.")

PutSx1(	"TMKR508"	, "02"		, "Ate ?"	, "Ate ?"		,;
		"Ate ?"		, "MV_CH0"	, "D"		, 8				,;
		0			, 0			, "G"		, ""			,;
		""			, ""		, ""		, "MV_PAR02"	,;
		""			, ""		, ""		, ""			,;
		""			, ""		, ""		, ""			,;
		""			, ""		, ""		, ""			,;
		""			, ""		, ""		, ""			,;
		{".TMKR50802."},;
		{".TMKR50802."},;
		{".TMKR50802."},;
		"Informe a data a ser pesquisada.")		
		
PutSx1(	"TMKR508"		, "03"		, "Da equipe ?"	, "Da equipe ?"	,;
		"Da equipe ?"	, "MV_CH0"	, "C"			, 2				,;
		0				, 0			, "G"			, ""			,;
		"SU0"			, ""		, ""			, "MV_PAR03"	,;
		""				, ""		, ""			, ""			,;
		""				, ""		, ""			, ""			,;
		""				, ""		, ""			, ""			,;
		""				, ""		, ""			, ""			,;
		{".TMKR50803."},;
		{".TMKR50803."},;
		{".TMKR50803."},;
		"Informe a equipe a ser pesquisada.")				

PutSx1(	"TMKR508"		, "04"		, "Ate a equipe ?"	, "Ate a equipe ?"	,;
		"Ate a equipe ?", "MV_CH0"	, "C"				, 2					,;
		0				, 0			, "G"				, ""				,;
		"SU0"			, ""		, ""				, "MV_PAR04"		,;
		""				, ""		, ""				, ""				,;
		""				, ""		, ""				, ""				,;
		""				, ""		, ""				, ""				,;
		""				, ""		, ""				, ""				,;
		{".TMKR50804."},;
		{".TMKR50804."},;
		{".TMKR50804."},;
		"Informe a equipe a ser pesquisada.")						
		
PutSx1(	"TMKR508"		, "05"		, "Do analista ?"	, "Do analista ?"	,;
		"Do analista ?"	, "MV_CH0"	, "C"				, 6					,;
		0				, 0			, "G"				, ""				,;
		"SU7"			, ""		, ""				, "MV_PAR05"		,;
		""				, ""		, ""				, ""				,;
		""				, ""		, ""				, ""				,;
		""				, ""		, ""				, ""				,;
		""				, ""		, ""				, ""				,;
		{".TMKR50805."},;
		{".TMKR50805."},;
		{".TMKR50805."},;
		"Informe o analista a ser pesquisado.")								
		
PutSx1(	"TMKR508"	   		, "06"		, "Ate o analista ?"	, "Ate o analista ?"	,;
		"Ate o analista ?"	, "MV_CH0"	, "C"					, 6						,;
		0					, 0			, "G"					, ""					,;
		"SU7"				, ""		, ""					, "MV_PAR06"			,;
		""					, ""		, ""					, ""					,;
		""					, ""		, ""					, ""					,;
		""					, ""		, ""					, ""					,;
		""					, ""		, ""					, ""					,;
		{".TMKR50806."},;
		{".TMKR50806."},;
		{".TMKR50806."},;
		"Informe o analista a ser pesquisado.")
		
PutSx1(	"TMKR508"		, "07"		, "Indicador ?"	, "Indicador ?"	,;
		"Indicador ?"	, "MV_CH0"	, "C"			, 6				,;
		0				, 0			, "G"			, ""			,;
		"SUT"			, ""		, ""			, "MV_PAR07"	,;
		""				, ""		, ""			, ""			,;
		""				, ""		, ""			, ""			,;
		""				, ""		, ""			, ""			,;
		""				, ""		, ""			, ""			,;
		{".TMKR50807."},;
		{".TMKR50807."},;
		{".TMKR50807."},;
		"Informe o indicador usado na comparação com o total.")		
		
PutSx1(	"TMKR508"				, "08"			, "Tipo de Relatorio ?"	, "Tipo de Relatorio ?"	,;
		"Tipo de Relatorio ?"	, "MV_CH0"		, "N"					, 1 					,;
		0						, 1				, "C" 					, ""					,;
		""						, ""			, ""					, "MV_PAR08"			,;
		"Sintetico"				, "Sintetico"	, "Sintetico"			, ""					,;
		"Analitico"				, "Analitico"	, "Analitico"			, ""					,;
		""						, ""			, ""					, ""					,;
		""						, ""			, ""					, ""					,;
		{".TMKR50808."},;
		{".TMKR50808."},;
		{".TMKR50808."},;
		 "Informe o tipo de relatório.")  
		 
/*----------------------------------------------------------------------------------------------------*/
	
PutSx1(	"PMSR400"	, "01"		, "De ?"	, "De ?"		,;
		"De ?"		, "MV_CH0"	, "D"		, 8				,;
		0			, 0			, "G"		, ""			,;
		""			, ""		, ""		, "MV_PAR01"	,;
		""			, ""		, ""		, ""			,;
		""			, ""		, ""		, ""			,;
		""			, ""		, ""		, ""			,;
		""			, ""		, ""		, ""			,;
		{".PMSR40001."},;
		{".PMSR40001."},;
		{".PMSR40001."},;
		"Informe a data a ser pesquisada.")

PutSx1(	"PMSR400"	, "02"		, "Ate ?"	, "Ate ?"		,;
		"Ate ?"		, "MV_CH0"	, "D"		, 8				,;
		0			, 0			, "G"		, ""			,;
		""			, ""		, ""		, "MV_PAR02"	,;
		""			, ""		, ""		, ""			,;
		""			, ""		, ""		, ""			,;
		""			, ""		, ""		, ""			,;
		""			, ""		, ""		, ""			,;
		{".PMSR40002."},;
		{".PMSR40002."},;
		{".PMSR40002."},;
		"Informe a data a ser pesquisada.")		 
		
PutSx1(	"PMSR400"		, "03"		, "Da equipe ?"	, "Da equipe ?"	,;
		"Da equipe ?"	, "MV_CH0"	, "C"			, 10			,;
		0				, 0			, "G"			, ""			,;
		"AED"			, ""		, ""			, "MV_PAR03"	,;
		""				, ""		, ""			, ""			,;
		""				, ""		, ""			, ""			,;
		""				, ""		, ""			, ""			,;
		""				, ""		, ""			, ""			,;
		{".PMSR40003."},;
		{".PMSR40003."},;
		{".PMSR40003."},;
		"Informe a equipe a ser pesquisada.")				

PutSx1(	"PMSR400"		, "04"		, "Ate a equipe ?"	, "Ate a equipe ?"	,;
		"Ate a equipe ?", "MV_CH0"	, "C"				, 10				,;
		0				, 0			, "G"				, ""				,;
		"AED"			, ""		, ""				, "MV_PAR04"		,;
		""				, ""		, ""				, ""				,;
		""				, ""		, ""				, ""				,;
		""				, ""		, ""				, ""				,;
		""				, ""		, ""				, ""				,;
		{".PMSR40004."},;
		{".PMSR40004."},;
		{".PMSR40004."},;
		"Informe a equipe a ser pesquisada.") 
		
PutSx1(	"PMSR400"		, "05"		, "Do pais ?"	, "Do pais ?"	,;
		"Do pais ?"		, "MV_CH0"	, "C"			, 3				,;
		0				, 0			, "G"			, ""			,;
		"SYA"			, ""		, ""			, "MV_PAR05"	,;
		""				, ""		, ""			, ""			,;
		""				, ""		, ""			, ""			,;
		""				, ""		, ""			, ""			,;
		""				, ""		, ""			, ""			,;
		{".PMSR40005."},;
		{".PMSR40005."},;
		{".PMSR40005."},;
		"Informe o pais a ser pesquisado.")				

PutSx1(	"PMSR400"		, "06"		, "Ate o pais ?"	, "Ate o pais ?"	,;
		"Ate o pais ?"	, "MV_CH0"	, "C"				, 3					,;
		0				, 0			, "G"				, ""				,;
		"SU0"			, ""		, ""				, "MV_PAR06"		,;
		""				, ""		, ""				, ""				,;
		""				, ""		, ""				, ""				,;
		""				, ""		, ""				, ""				,;
		""				, ""		, ""				, ""				,;
		{".PMSR40006."},;
		{".PMSR40006."},;
		{".PMSR40006."},;
		"Informe o pais a ser pesquisado.")
		
PutSx1(	"PMSR400"			, "07"		, "Da ocorrencia ?"	, "Da ocorrencia ?"	,;
		"Da ocorrencia ?"	, "MV_CH0"	, "C"			, 8				,;
		0					, 0			, "G"			, ""			,;
		"QID"				, ""		, ""			, "MV_PAR07"	,;
		""					, ""		, ""			, ""			,;
		""					, ""		, ""			, ""			,;
		""					, ""		, ""			, ""			,;
		""					, ""		, ""			, ""			,;
		{".PMSR40007."},;
		{".PMSR40007."},;
		{".PMSR40007."},;
		"Informe a ocorrencia a ser pesquisada.")				

PutSx1(	"PMSR400"			, "08"		, "Ate a ocorrencia ?"	, "Ate a ocorrencia ?"	,;
		"Ate a ocorrencia ?", "MV_CH0"	, "C"					, 8					,;
		0					, 0			, "G"				, ""				,;
		"QID"				, ""		, ""				, "MV_PAR08"		,;
		""					, ""		, ""				, ""				,;
		""					, ""		, ""				, ""				,;
		""					, ""		, ""				, ""				,;
		""					, ""		, ""				, ""				,;
		{".PMSR40008."},;
		{".PMSR40008."},;
		{".PMSR40008."},;
		"Informe a ocorrencia a ser pesquisada.")	 


PutSx1(	"PMSR400"		, "09"		, "Pais nacional ?"	, "Pais nacional ?"	,;
		"Pais nacional ?", "MV_CH0"	, "C"				, 3					,;
		0				, 0			, "G"				, ""				,;
		"SYA"			, ""		, ""				, "MV_PAR09"		,;
		""				, ""		, ""				, ""				,;
		""				, ""		, ""				, ""				,;
		""				, ""		, ""				, ""				,;
		""				, ""		, ""				, ""				,;
		{".PMSR40009."},;
		{".PMSR40009."},;
		{".PMSR40009."},;
		"Informe o pais nacional a ser contabilizado.") 
		
PutSx1(	"PMSR400"				, "10"			, "Tipo de Relatorio ?"	, "Tipo de Relatorio ?"	,;
		"Tipo de Relatorio ?"	, "MV_CH0"		, "N"					, 1 					,;
		0						, 1				, "C" 					, ""					,;
		""						, ""			, ""					, "MV_PAR10"			,;
		"Sintetico"				, "Sintetico"	, "Sintetico"			, ""					,;
		"Analitico"				, "Analitico"	, "Analitico"			, ""					,;
		""						, ""			, ""					, ""					,;
		""						, ""			, ""					, ""					,;
		{".PMSR40010."},;
		{".PMSR40010."},;
		{".PMSR40010."},;
		 "Informe o tipo de relatório.") 
		 
PutSx1("TMKR506","01","De ?","De ?","De ?","MV_CH0",;
	"D" ,8,0,0,"G","",;
	"", "","",;
	"MV_PAR01","","","","'31/12/04'",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	"Informe a data a ser pesquisada.")		

PutSx1("TMKR506","02","Ate ?","Ate ?","Ate ?","MV_CH0",;
	"D" ,8,0,0,"G","",;
	"", "","",;
	"MV_PAR02","","","","'31/12/04'",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	"Informe a data a ser pesquisada.")		

PutSx1("TMKR506","03","Do Produto ?","Do Produto?","Do Produto?","MV_CH0",;
	"C" ,15,0,0,"G","",;
	"SB1", "","",;
	"MV_PAR03","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o Produto a ser pesquisado.", " ", " "},;
	{"Informe o Produtoa ser pesquisado.", " ", " "},;
	{"Informe o Produto a ser pesquisado.", " ", " "},;
	"Informe o Produto a ser pesquisado. ")		
	
PutSx1("TMKR506","04","Ate o Produto?","Ate o Produto?","Ate o Produto?","MV_CH0",;
	"C" ,15,0,0,"G","",;
	"SB1", "","",;
	"MV_PAR04","","","","ZZZZZZ",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o Produto a ser pesquisado.", " ", " "},;
	{"Informe o Produto a ser pesquisado.", " ", " "},;
	{"Informe o Produto a ser pesquisado.", " ", " "},;
	"Informe o Produto a ser pesquisado. ")			

PutSx1("TMKR506","05","Do Grupo ?","Do Grupo ?","Do Grupo ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SU0", "","",;
	"MV_PAR05","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o grupo a ser pesquisado."},;
	{"Informe o grupo a ser pesquisado."},;
	{"Informe o grupo a ser pesquisado."},;
	"Informe o grupo a ser pesquisado." )		

PutSx1("TMKR506","06","Ate Grupo ?","Ate Grupo ?","Ate Grupo ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SU0", "","",;
	"MV_PAR06","","","","ZZZZZZ",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o grupo a ser pesquisado."},;
	{"Informe o grupo a ser pesquisado."},;
	{"Informe o grupo a ser pesquisado."},;
	"Informe o grupo a ser pesquisado. ")			


PutSx1("TMKR506","07","Do Analista ?","Do Analista ?","Do Analista ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SU7", "","",;
	"MV_PAR07","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o analista a ser pesquisado." },;
	{"Informe o analista a ser pesquisado." },;
	{"Informe o analista a ser pesquisado." },;
	"Informe o analista a ser pesquisado. ")		
	
PutSx1("TMKR506","08","Ate o Analista ?","Ate o Analista ?","Ate o Analista ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SU7", "","",;
	"MV_PAR08","","","","ZZZZZZ",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o analista a ser pesquisado."},;
	{"Informe o analista a ser pesquisado."},;
	{"Informe o analista a ser pesquisado."},;
	"Informe o analista a ser pesquisado. ")				

PutSx1("TMKR506","09","Tipo de Data ?","Tipo de Data ?","Tipo de Data ?","MV_CH0",;
	"N" ,1,0,1,"C","",;
	"", "","",;
	"MV_PAR09","Abertura","Abertura","Openning","",;
	"Data do SLA","Data do SLA","Data do SLA",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o tipo de data. Data de Abertura serão analisados os chamados a partir da Data de Abertura ou Data do SLA seão analisados o chamados a partir da Data de vencimento do SLA ."},;
	{"Informe o tipo de relatório. Analitico exibe um relatorio detalhado e Sintético exibe um relatorio apenas com os totais apurados."},;
	{"Informe o tipo de relatório. Analitico exibe um relatorio detalhado e Sintético exibe um relatorio apenas com os totais apurados."},;
	"Informe o tipo de relatório. Analitico exibe um relatorio detalhado e Sintético exibe um relatorio apenas com os totais apurados.")					


PutSx1("TMKR506","10","Do Cliente ?","Do Cliente ?","Do Cliente ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"VSC", "","",;
	"MV_PAR10","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o código do Cliente a ser pesquisado."},;
	{"Informe o código do Cliente a ser pesquisado."},;
	{"Informe o código do Cliente a ser pesquisado."},;
	"Informe o código do Cliente a ser pesquisado.")	
	
PutSx1("TMKR506","11","Da Loja ?","Da Loja ?","Da Loja ?","MV_CH0",;
	"C" ,2,0,0,"G","",;
	"", "","",;
	"MV_PAR11","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o código da Loja ser pesquisado."},;
	{"Informe o código da Loja ser pesquisado."},;
	{"Informe o código da Loja ser pesquisado."},;
	"Informe o código da Loja ser pesquisado.")		

PutSx1("TMKR506","12","Ate o Cliente ?","Ate o Cliente ?","Ate o Cliente ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"VSC", "","",;
	"MV_PAR12","","","","ZZZZZZ",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o código do Cliente a ser pesquisado."},;
	{"Informe o código do Cliente a ser pesquisado."},;
	{"Informe o código do Cliente a ser pesquisado."},;
	"Informe o código do Cliente a ser pesquisado.")	
	
PutSx1("TMKR506","13","Ate a Loja ?","Ate a Loja ?","Ate a Loja ?","MV_CH0",;
	"C" ,2,0,0,"G","",;
	"", "","",;
	"MV_PAR13","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o código da Loja ser pesquisado."},;
	{"Informe o código da Loja ser pesquisado."},;
	{"Informe o código da Loja ser pesquisado."},;
	"Informe o código da Loja ser pesquisado.")	  
	
PutSx1("TMKR506","14","Status do Chamado ?","Status do Chamado ?","Status do Chamado ?","MV_CH0",;
	"N" ,1,0,1,"C","",;
	"", "","",;
	"MV_PAR14","Em Aberto","Em Aberto","Em Aberto","",;
	"Pendente","Pendente","Pendente",;
	"Encerrado","Encerrado","Encerrado",;
	"Todos","Todos","Todos",;
	"","","",;
	{"Informe qual status do chamado será exibido no relatório."},;
	{"Informe qual status do chamado será exibido no relatório."},;
	{"Informe qual status do chamado será exibido no relatório."},;
	"Informe qual status do chamado será exibido no relatório.")
	
PutSx1("TMKR506","15","Do Chamado ?","Do Chamado ?","Do Chamado ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"", "","",;
	"MV_PAR15","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o código do chamado a ser pesquisado."},;
	{"Informe o código do chamado a ser pesquisado."},;
	{"Informe o código do chamado a ser pesquisado."},;
	"Informe o código do chamado a ser pesquisado.")
	
PutSx1("TMKR506","16","Ate o Chamado ?","Ate o Chamado ?","Ate o Chamado ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"", "","",;
	"MV_PAR16","","","","ZZZZZZ",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o código do chamado a ser pesquisado."},;
	{"Informe o código do chamado a ser pesquisado."},;
	{"Informe o código do chamado a ser pesquisado."},;
	"Informe o código do chamado a ser pesquisado.")		
	
PutSx1("TMK510HI","01","De ?","De ?","De ?","MV_CH0",;
	"D" ,8,0,0,"G","",;
	"", "","",;
	"MV_PAR01","","","","'31/12/04'",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	"Informe a data a ser pesquisada.")		

PutSx1("TMK510HI","02","Ate ?","Ate ?","Ate ?","MV_CH0",;
	"D" ,8,0,0,"G","",;
	"", "","",;
	"MV_PAR02","","","","'31/12/04'",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	"Informe a data a ser pesquisada.")		


PutSx1("TMK510HI","03","Do Chamado ?","Do Chamado ?","Do Chamado ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"", "","",;
	"MV_PAR03","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o código do chamado a ser pesquisado."},;
	{"Informe o código do chamado a ser pesquisado."},;
	{"Informe o código do chamado a ser pesquisado."},;
	"Informe o código do chamado a ser pesquisado.")
	
PutSx1("TMK510HI","04","Ate o Chamado ?","Ate o Chamado ?","Ate o Chamado ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"", "","",;
	"MV_PAR04","","","","ZZZZZZ",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o código do chamado a ser pesquisado."},;
	{"Informe o código do chamado a ser pesquisado."},;
	{"Informe o código do chamado a ser pesquisado."},;
	"Informe o código do chamado a ser pesquisado.")	


PutSx1("TMK510HI","05","Status do Chamado ?","Status do Chamado ?","Status do Chamado ?","MV_CH0",;
	"N" ,1,0,1,"C","",;
	"", "","",;
	"MV_PAR05","Em Aberto","Em Aberto","Em Aberto","",;
	"Pendente","Pendente","Pendente",;
	"Encerrado","Encerrado","Encerrado",;
	"Todos","Todos","Todos",;
	"","","",;
	{"Informe qual status do chamado será exibido no relatório."},;
	{"Informe qual status do chamado será exibido no relatório."},;
	{"Informe qual status do chamado será exibido no relatório."},;
	"Informe qual status do chamado será exibido no relatório.")	



PutSx1("TMK510HI","06","Do Cliente ?","Do Cliente ?","Do Cliente ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"VSC", "","",;
	"MV_PAR06","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o código do Cliente a ser pesquisado."},;
	{"Informe o código do Cliente a ser pesquisado."},;
	{"Informe o código do Cliente a ser pesquisado."},;
	"Informe o código do Cliente a ser pesquisado.")	
	
PutSx1("TMK510HI","07","Da Loja ?","Da Loja ?","Da Loja ?","MV_CH0",;
	"C" ,2,0,0,"G","",;
	"", "","",;
	"MV_PAR07","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o código da Loja ser pesquisado."},;
	{"Informe o código da Loja ser pesquisado."},;
	{"Informe o código da Loja ser pesquisado."},;
	"Informe o código da Loja ser pesquisado.")		

PutSx1("TMK510HI","08","Ate o Cliente ?","Ate o Cliente ?","Ate o Cliente ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"VSC", "","",;
	"MV_PAR08","","","","ZZZZZZ",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o código do Cliente a ser pesquisado."},;
	{"Informe o código do Cliente a ser pesquisado."},;
	{"Informe o código do Cliente a ser pesquisado."},;
	"Informe o código do Cliente a ser pesquisado.")	
	
PutSx1("TMK510HI","09","Ate a Loja ?","Ate a Loja ?","Ate a Loja ?","MV_CH0",;
	"C" ,2,0,0,"G","",;
	"", "","",;
	"MV_PAR09","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o código da Loja ser pesquisado."},;
	{"Informe o código da Loja ser pesquisado."},;
	{"Informe o código da Loja ser pesquisado."},;
	"Informe o código da Loja ser pesquisado.")	 
	
PutSx1("TMKR509","01","De ?","De ?","De ?","MV_CH0",;
	"D" ,8,0,0,"G","",;
	"", "","",;
	"MV_PAR01","","","","'31/12/04'",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	"Informe a data a ser pesquisada.")		

PutSx1("TMKR509","02","Ate ?","Ate ?","Ate ?","MV_CH0",;
	"D" ,8,0,0,"G","",;
	"", "","",;
	"MV_PAR02","","","","'31/12/04'",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe a data a ser pesquisada."},; 
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	"Informe a data a ser pesquisada.")		
	

PutSx1("TMKR509","03","Do Grupo ?","Do Grupo ?","Do Grupo ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SU0", "","",;
	"MV_PAR03","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o grupo a ser pesquisado."},;
	{"Informe o grupo a ser pesquisado."},;
	{"Informe o grupo a ser pesquisado."},;
	"Informe o grupo a ser pesquisado." )		

PutSx1("TMKR509","04","Ate Grupo ?","Ate Grupo ?","Ate Grupo ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SU0", "","",;
	"MV_PAR04","","","","ZZZZZZ",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o grupo a ser pesquisado."},;
	{"Informe o grupo a ser pesquisado."},;
	{"Informe o grupo a ser pesquisado."},;
	"Informe o grupo a ser pesquisado. ")

PutSx1("TMKR509","05","Do Analista ?","Do Analista ?","Do Analista ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SU7", "","",;
	"MV_PAR05","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o analista a ser pesquisado." },;
	{"Informe o analista a ser pesquisado." },;
	{"Informe o analista a ser pesquisado." },;
	"Informe o analista a ser pesquisado. ")		
	
PutSx1("TMKR509","06","Ate o Analista ?","Ate o Analista ?","Ate o Analista ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SU7", "","",;
	"MV_PAR06","","","","ZZZZZZ",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o analista a ser pesquisado."},;
	{"Informe o analista a ser pesquisado."},;
	{"Informe o analista a ser pesquisado."},;
	"Informe o analista a ser pesquisado. ")

PutSx1("TMKR509","07","Tipo de relatorio ?","Tipo de relatorio ?","Tipo de relatorio ?","MV_CH0",;
	"N" ,1,0,1,"C","",;
	"", "","",;
	"MV_PAR07","Analitico","Analitico","Detailed","",;
	"Sintetico","Sintetico","Summarized",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o tipo de relatório. Analitico exibe um relatorio detalhado e Sintético exibe um relatorio apenas com os totais apurados."},;
	{"Informe o tipo de relatório. Analitico exibe um relatorio detalhado e Sintético exibe um relatorio apenas com os totais apurados."},;
	{"Informe o tipo de relatório. Analitico exibe um relatorio detalhado e Sintético exibe um relatorio apenas com os totais apurados."},;
	"Informe o tipo de relatório. Analitico exibe um relatorio detalhado e Sintético exibe um relatorio apenas com os totais apurados.")

PutSx1("TMKR509","08","Indicador (Ch. Solucionado)","Indicador (Ch. Solucionado)","Indicador (Ch. Solucionado)","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SUT", "","",;
	"MV_PAR08","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o indicador utilizado para identificar os chamados solucionados durante o atendimento."},;
	{"Informe o indicador utilizado para identificar os chamados solucionados durante o atendimento."},;
	{"Informe o indicador utilizado para identificar os chamados solucionados durante o atendimento."},;
	"Informe o indicador utilizado para identificar os chamados solucionados durante o atendimento.")				

PutSx1("TMKR509","09","Indicador (Iter. Produtivas)","Indicador ((Iter. Produtivas)","Indicador ((Iter. Produtivas)","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SUT", "","",;
	"MV_PAR09","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o indicador utilizado para identificar as interações produtivas no atendimento."},;
	{"Informe o indicador utilizado para identificar as interações produtivas no atendimento."},;
	{"Informe o indicador utilizado para identificar as interações produtivas no atendimento."},;
	"Informe o indicador utilizado para identificar as interações produtivas no atendimento.")				

PutSx1("TMKR509","10","Indicador (Iter. Não Produtivas)","Indicador (Iter. Não Produtivas)","Indicador (Iter. Não Produtivas)","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SUT", "","",;
	"MV_PAR10","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o indicador utilizado para identificar as interações não produtivas no atendimento."},;
	{"Informe o indicador utilizado para identificar as interações não produtivas no atendimento."},;
	{"Informe o indicador utilizado para identificar as interações não produtivas no atendimento."},;
	"Informe o indicador utilizado para identificar as interações não produtivas no atendimento.")				

PutSx1("TMKR509","11","Indicador (Reabertura Ch.)","Indicador (Reabertura Ch.)","Indicador (Reabertura Ch.)","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SUT", "","",;
	"MV_PAR11","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o indicador utilizado para identificar a reabertura de chamados durante o atendimento."},;
	{"Informe o indicador utilizado para identificar a reabertura de chamados durante o atendimento."},;
	{"Informe o indicador utilizado para identificar a reabertura de chamados durante o atendimento."},;
	"Informe o indicador utilizado para identificar a reabertura de chamados durante o atendimento.")				
	
PutSx1("TMKR509","12","Indicador (Rejeição FNC)","Indicador (Rejeição FNC)","Indicador (Rejeição FNC)","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SUT", "","",;
	"MV_PAR12","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o indicador utilizado para identificar a rejeição de uma fnc."},;
	{"Informe o indicador utilizado para identificar a rejeição de uma fnc."},;
	{"Informe o indicador utilizado para identificar a rejeição de uma fnc."},;
	"Informe o indicador utilizado para identificar a rejeição de uma fnc.")					
	
PutSx1("TMKR509","13","Indicador (Abertura de Ch.)","Indicador (Abertura de Ch.)","Indicador (Abertura de Ch.)","MV_CH0",; 
	"C" ,6,0,0,"G","",;
	"SUT", "","",;
	"MV_PAR13","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o indicador utilizado para identificar a abertura de chamados."},; 
	{"Informe o indicador utilizado para identificar a abertura de chamados."},;
	{"Informe o indicador utilizado para identificar a abertura de chamados."},;
	"Informe o indicador utilizado para identificar a abertura de chamados.")	

	
Return(NIl)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UpdHelpDesk  ºAutor  ³                 º Data ³             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria o modelo de atendimento Help Desk                      º±±
±±º          |                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP8                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function UpdHelpDesk()

//Botoes na tela de atendimento					
Local aSKJ 		:= {}															//Registros a serem inseridos
Local aEstrutSKJ:= {"KJ_FILIAL",	"KJ_CODIGO",	"KJ_CODTELE", 	"KJ_TIPO",; 	//Estrutura do SKJ
					"KJ_NOME",		"KJ_POSICAO",	"KJ_AJUDA",		"KJ_IMAGEM",;
					"KJ_CDBLOCK",	"KJ_USERLVL"}      
Local nKACodigo := "000001"
			
//Modelos de Atendimento
Local aSKA 		:= {}															//Registros a serem inseridos
Local aEstrutSKA:= {"KA_FILIAL",	"KA_CODIGO", 	"KA_NOME", 		"KA_ALIMAST",; 	//Estrutura do Ska
					"KA_ALIDET", 	"KA_ABRTELA",	"KA_CONTSEL",	"KA_ANTGRAV",;
					"KA_APOGRAV",	"KA_ENCTELA", 	"KA_PEBTNOK",	"KA_PEHIST",;
					"KA_CPCONT",	"KA_CPNMENT",	"KA_CPCHAVE",	"KA_CPIDXCH",;
					"KA_CPGDINI",	"KA_PEGDIT",	"KA_CMPKEY",	"KA_OPCODI",;
					"KA_REGCOD"}

//Relacionamento de Tabelas					
Local aSKB 		:= {}															//Registros a serem inseridos
Local aEstrutSKB:= {"KB_FILIAL",	"KB_CODIGO",	"KB_CODTELE", 	"KB_CPOMAST",; 	//Estrutura do SKA
					"KB_CPODET"}

//Cria o Serviço do SLA
Local aSUI 		:= {}															//Registros a serem inseridos
Local aEstrutSUI:= {"UI_FILIAL",	"UI_CODIGO", 	"UI_NOME", 		"UI_SEVERI",; 
					"UI_CONFIR"}
					
//Cria o Serviço do SLA
Local aSUJ 		:= {}															//Registros a serem inseridos
Local aEstrutSUJ:= {"UJ_FILIAL",	"UJ_ENTIDA",	"UJ_DESCRI",	"UJ_VALOR",;
					"UJ_CODIGO"}					
										
Local nCount																	//Contador utilizado no Loop
Local nItens																	//Total de itens do SXA
Local nCols																		//Colunas do SXA
Local nUICodigo := ""

nKACodigo := TKNUMERO('SKA','KA_CODIGO')      
ConfirmSX8()
nUICodigo := TKNUMERO('SUI','UI_CODIGO')                             
ConfirmSX8()

//SKA
//AAdd(aSKA,{xFilial("SKA"),"KA_CODIGO","KA_NOME","KA_ALIMAST","KA_ALIDET","KA_ABRTELA","KA_CONTSEL","KA_ANTGRAV","KA_APOGRAV","KA_ENCTELA","KA_PEBTNOK","KA_PEHIST","KA_CPCONT","KA_CPNMENT","KA_CPCHAVE","KA_CPIDXCH","KA_CPGDINI","KA_PEGDIT"})
AAdd(aSKA,{xFilial("SKA"),nKACodigo,"Help Desk","ADE","ADF","TK510CRGIT","","TK510BGRVIT","TK510GRVIT","TK510Fecha","","TMKA510H","ADE_CODCON","ADE_ENTIDA","ADE_CHAVE","ADE_CODIGO","ADF_ITEM","", "ADE_CODCAM", "ADE_OPERAC", "ADE_CODIGO"})
ConfirmSX8()

//SKB
//AAdd(aSKB,{"KB_FILIAL",	"KB_CODIGO",	"KB_CODTELE", 	"KB_CPOMAST",	"KB_CPODET"})    
AAdd(aSKB,{xFilial("SKB"),	TKNUMERO('SKB','KB_CODIGO'),	nKACodigo, 	"ADE_FILIAL",	"ADF_FILIAL"})
ConfirmSX8()
AAdd(aSKB,{xFilial("SKB"),	TKNUMERO('SKB','KB_CODIGO'),	nKACodigo, 	"ADE_CODIGO",	"ADF_CODIGO"})
ConfirmSX8()

//SKJ
//AAdd(aSKJ,{"KJ_FILIAL","KJ_CODIGO","KJ_CODTELE","KJ_TIPO","KJ_NOME","KJ_POSICAO",	"KJ_AJUDA","KJ_IMAGEM","KJ_CDBLOCK"})
AAdd(aSKJ,{xFilial("SKJ"),TKNUMERO('SKJ','KJ_CODIGO'),nKACodigo,"1","Transfe","1","Transferir um chamado para outra equipe de atendimento","COMIMG16","TK510TRANSFAT","0"})
ConfirmSX8()
AAdd(aSKJ,{xFilial("SKJ"),TKNUMERO('SKJ','KJ_CODIGO'),nKACodigo,"1","Associa","2",	"Procura e associa chamados semelhantes","GACIMG32","TK510FNDCAL","0"})
ConfirmSX8()
AAdd(aSKJ,{xFilial("SKJ"),TKNUMERO('SKJ','KJ_CODIGO'),nKACodigo,"1","Banco"  ,"3",	"Banco de Conhecimento","EDITWEB","Tk510KBase","0"})
ConfirmSX8()
AAdd(aSKJ,{xFilial("SKJ"),TKNUMERO('SKJ','KJ_CODIGO'),nKACodigo,"1","Imprime","4",	"Imprime o chamado atual","IMPRESSAO","TK510Imprime","0"})
ConfirmSX8()

//Aadd(aSUI,{"UI_FILIAL","UI_CODIGO","UI_NOME","UI_SEVERI","UI_CONFIR"})
Aadd(aSUI,{xFilial("SUI"),nUICodigo,"Help Desk","TK510CRITIC()","1"})

//AAdd(aSUJ,{"UJ_FILIAL","UJ_ENTIDA","UJ_DESCRI","UJ_VALOR","UJ_CODIGO"})
AAdd(aSUJ,{xFilial("SUJ"),"SA1","Clientes","ADE->ADE_CHAVE"		,nUICodigo})
AAdd(aSUJ,{xFilial("SUJ"),"SB1","Descrição Genérica de Produto","ADE->ADE_CODSB1" 	,nUICodigo})
AAdd(aSUJ,{xFilial("SUJ"),"SU0","Grupo de Atendimento","ADE->ADE_GRUPO" 	,nUICodigo})


AAdd(aSKJ,{xFilial("SKJ"),TKNUMERO('SKJ','KJ_CODIGO'),nKACodigo,"1","Compart","1","Consulta os chamados compartilhados por este chamado","bmpgroup","Tk510IConGr","0"})
AAdd(aSKJ,{xFilial("SKJ"),TKNUMERO('SKJ','KJ_CODIGO'),nKACodigo,"1","Reprogr","1","","S4SB014N","TK510ReprogSLA","0"}) // "Reprograma o prazo de SLA dos chamados"


dbSelectArea("SKA")
dbSetOrder(1)     //KA_FILIAL+KA_CODIGO
nItens := Len(aSKA)
For nCount := 1 To nItens  
	If !dbSeek(aSKA[nCount][1] + aSKA[nCount][2])
		RecLock("SKA",.T.)
		For nCols:=1 To Len(aSKA[nCount])
			If FieldPos(aEstrutSKA[nCols])>0
				FieldPut(FieldPos(aEstrutSKA[nCols]),aSKA[nCount,nCols])
			EndIf
		Next nCols
		dbCommit()
		MsUnLock()			
	EndIf
Next nCount      

dbSelectArea("SKB")
dbSetOrder(2)     //KB_FILIAL+KB_CODTELE+KB_CODIGO
nItens := Len(aSKB)
For nCount := 1 To nItens  
	If !dbSeek(aSKB[nCount][1] + aSKB[nCount][3] + aSKB[nCount][2])
		RecLock("SKB",.T.)
		For nCols:=1 To Len(aSKB[nCount])
			If FieldPos(aEstrutSKB[nCols])>0
				FieldPut(FieldPos(aEstrutSKB[nCols]),aSKB[nCount,nCols])
			EndIf
		Next nCols
		dbCommit()
		MsUnLock()			
	EndIf
Next nCount

dbSelectArea("SKJ")
dbSetOrder(3)     //KJ_FILIAL+KJ_CODTELE+KJ_CODIGO
nItens := Len(aSKJ)
For nCount := 1 To nItens  
	If !dbSeek(aSKJ[nCount][1] + aSKJ[nCount][3] + aSKJ[nCount][2])
		RecLock("SKJ",.T.)
		For nCols:=1 To Len(aSKJ[nCount])
			If FieldPos(aEstrutSKJ[nCols])>0
				FieldPut(FieldPos(aEstrutSKJ[nCols]),aSKJ[nCount,nCols])
			EndIf
		Next nCols
		dbCommit()
		MsUnLock()			
	EndIf
Next nCount     

dbSelectArea("SUI")
dbSetOrder(1)     //UI_FILIAL+UI_CODIGO
nItens := Len(aSUI)
For nCount := 1 To nItens  
	If !dbSeek(aSUI[nCount][1] + aSUI[nCount][2])
		RecLock("SUI",.T.)
		For nCols:=1 To Len(aSUI[nCount])
			If FieldPos(aEstrutSUI[nCols])>0
				FieldPut(FieldPos(aEstrutSUI[nCols]),aSUI[nCount,nCols])
			EndIf
		Next nCols
		dbCommit()
		MsUnLock()			
	EndIf
Next nCount   

dbSelectArea("SUJ")
dbSetOrder(1)     //UJ_FILIAL+UJ_CODIGO+UJ_ENTIDA
nItens := Len(aSUJ)
For nCount := 1 To nItens  
	If !dbSeek(aSUJ[nCount][1] + aSUJ[nCount][5] + aSUJ[nCount][2])
		RecLock("SUJ",.T.)
		For nCols:=1 To Len(aSUJ[nCount])
			If FieldPos(aEstrutSUJ[nCols])>0
				FieldPut(FieldPos(aEstrutSUJ[nCols]),aSUJ[nCount,nCols])
			EndIf
		Next nCols
		dbCommit()
		MsUnLock()			
	EndIf
Next nCount
   

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UpdHelpDesk  ºAutor  ³                 º Data ³             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria o modelo de atendimento Help Desk                      º±±
±±º          |                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UpdModAtend()

//Modelos de Atendimento
Local aSKA 		:= {}															//Registros a serem inseridos
Local aEstrutSKA:= {"KA_FILIAL",	"KA_CODIGO", 	"KA_NOME", 		"KA_ALIMAST",; 	//Estrutura do Ska
					"KA_ALIDET", 	"KA_ABRTELA",	"KA_CONTSEL",	"KA_ANTGRAV",;
					"KA_APOGRAV",	"KA_ENCTELA", 	"KA_PEBTNOK",	"KA_PEHIST",;
					"KA_CPCONT",	"KA_CPNMENT",	"KA_CPCHAVE",	"KA_CPIDXCH",;
					"KA_CPGDINI",	"KA_PEGDIT",	"KA_CMPKEY",	"KA_OPCODI",;
					"KA_REGCOD"}

//Relacionamento de Tabelas					
Local aSKB 		:= {}															//Registros a serem inseridos
Local aEstrutSKB:= {"KB_FILIAL",	"KB_CODIGO",	"KB_CODTELE", 	"KB_CPOMAST",; 	//Estrutura do SKA
					"KB_CPODET"}

//Botoes na tela de atendimento					
Local aSKJ 		:= {}															//Registros a serem inseridos
Local aEstrutSKJ:= {"KJ_FILIAL",	"KJ_CODIGO",	"KJ_CODTELE", 	"KJ_TIPO",; 	//Estrutura do SKJ
					"KJ_NOME",		"KJ_POSICAO",	"KJ_AJUDA",		"KJ_IMAGEM",;
					"KJ_CDBLOCK"}

//Cria o Serviço do SLA
Local aSUI 		:= {}															//Registros a serem inseridos
Local aEstrutSUI:= {"UI_FILIAL",	"UI_CODIGO", 	"UI_NOME", 		"UI_SEVERI",; 
					"UI_CONFIR"}
					
//Cria o Serviço do SLA
Local aSUJ 		:= {}															//Registros a serem inseridos
Local aEstrutSUJ:= {"UJ_FILIAL",	"UJ_ENTIDA",	"UJ_DESCRI",	"UJ_VALOR",;
					"UJ_CODIGO"}					
										
Local nCount																	//Contador utilizado no Loop
Local nItens																	//Total de itens do SXA
Local nCols																		//Colunas do SXA                                                                           

Conout('Atualizando modelo de atendimento.')
                  
dbSelectArea("SKA")
dbSetOrder(1)     //KA_FILIAL+KA_CODIGO
nItens := Len(aSKA)
For nCount := 1 To nItens  
	If !dbSeek(aSKA[nCount][1] + aSKA[nCount][2])
		RecLock("SKA",.T.)
		For nCols:=1 To Len(aSKA[nCount])
			If FieldPos(aEstrutSKA[nCols])>0
				FieldPut(FieldPos(aEstrutSKA[nCols]),aSKA[nCount,nCols])
			EndIf
		Next nCols
		dbCommit()
		MsUnLock()			
	EndIf
Next nCount      

dbSelectArea("SKB")
dbSetOrder(2)     //KB_FILIAL+KB_CODTELE+KB_CODIGO
nItens := Len(aSKB)
For nCount := 1 To nItens  
	If !dbSeek(aSKB[nCount][1] + aSKB[nCount][3] + aSKB[nCount][2])
		RecLock("SKB",.T.)
		For nCols:=1 To Len(aSKB[nCount])
			If FieldPos(aEstrutSKB[nCols])>0
				FieldPut(FieldPos(aEstrutSKB[nCols]),aSKB[nCount,nCols])
			EndIf
		Next nCols
		dbCommit()
		MsUnLock()			
	EndIf
Next nCount

dbSelectArea("SKJ")
dbSetOrder(3)     //KJ_FILIAL+KJ_CODTELE+KJ_CODIGO
nItens := Len(aSKJ)
For nCount := 1 To nItens  
	If !dbSeek(aSKJ[nCount][1] + aSKJ[nCount][3] + aSKJ[nCount][2])
		RecLock("SKJ",.T.)
		For nCols:=1 To Len(aSKJ[nCount])
			If FieldPos(aEstrutSKJ[nCols])>0
				FieldPut(FieldPos(aEstrutSKJ[nCols]),aSKJ[nCount,nCols])
			EndIf
		Next nCols
		dbCommit()
		MsUnLock()			
	EndIf
Next nCount     

dbSelectArea("SUI")
dbSetOrder(1)     //UI_FILIAL+UI_CODIGO
nItens := Len(aSUI)
For nCount := 1 To nItens  
	If !dbSeek(aSUI[nCount][1] + aSUI[nCount][2])
		RecLock("SUI",.T.)
		For nCols:=1 To Len(aSUI[nCount])
			If FieldPos(aEstrutSUI[nCols])>0
				FieldPut(FieldPos(aEstrutSUI[nCols]),aSUI[nCount,nCols])
			EndIf
		Next nCols
		dbCommit()
		MsUnLock()			
	EndIf
Next nCount   

dbSelectArea("SUJ")
dbSetOrder(1)     //UJ_FILIAL+UJ_CODIGO+UJ_ENTIDA
nItens := Len(aSUJ)
For nCount := 1 To nItens  
	If !dbSeek(aSUJ[nCount][1] + aSUJ[nCount][5] + aSUJ[nCount][2])
		RecLock("SUJ",.T.)
		For nCols:=1 To Len(aSUJ[nCount])
			If FieldPos(aEstrutSUJ[nCols])>0
				FieldPut(FieldPos(aEstrutSUJ[nCols]),aSUJ[nCount,nCols])
			EndIf
		Next nCols
		dbCommit()
		MsUnLock()			
	EndIf
Next nCount

Return Nil
