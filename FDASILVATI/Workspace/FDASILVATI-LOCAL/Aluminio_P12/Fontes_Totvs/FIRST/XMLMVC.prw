#include 'totvs.ch'
#INCLUDE 'FWMVCDEF.CH'

#xTranslate GETVALUE <bCode> [DEFAULT <uValue>] => GetValProt(<{bCode}> [, <uValue>])

	
/*/{Protheus.doc} XMLFormStruct

Função criada para carregar uma estrutura para MVC a partir de um XML

@author thiago.santos
@since 27/08/2013
@version 1.0
		
@param nType, numérico, 1 - Modelo, 2 - Visualização
@param oNode, objeto, Nó do XML onde se basear 
@param aStru, array, Parâmetro de saída para capturar a estrutura de tabela que reflita a estrutura de mvc montada 

@return objeto, Um objeto de estrutura para MVC

@todo Esta funçõa não está em uso e é um trabalho em desenvolvimento para futuras necessidades.

/*/
Function XMLFormStruct(nType, oNode, aStru)

Return IIF(nType == 1, XMLModStru(oNode, @aStru), XMLViwStru(oNode))

/*/{Protheus} XMLModStru

Função criada para carregar uma estrutura de modelo para MVC a partir de um XML

@author thiago.santos
@since 27/08/2013
@version 1.0
		
@param oNode, objeto, Nó do XML onde se basear 
@param aStru, array, Parâmetro de saída para capturar a estrutura de tabela que reflita a estrutura de mvc montada 

@return objeto, Um objeto de estrutura para MVC

@todo Esta funçõa não está em uso e é um trabalho em desenvolvimento para futuras necessidades.

/*/
Static Function XMLModStru(aNodes, aStru)
Local oStru      := FWFormModelStruct():New()
Local nI
Local oField
Local lIsKey
Local lNoUpd

If ValType(aNodes) != "A"
	aNodes := { aNodes }
EndIf

For nI := 1 To Len(aNodes)
	oField := aNodes[nI]
	lIsKey := GETVALUE Left(oField:_IsKey:TEXT,1) $ "TVSYtvsy" DEFAULT .F.
	lNoUpd := lIsKey	//Posteriormente receberá nova regra

	oStru:AddField (	oField:_Title:TEXT;
					,	GETVALUE oField:_ToolTip:TEXT;
					,	GETVALUE oField:_ID:TEXT;
					,	oField:_Type:_TEXT;
					, 	Val(oField:_Length:TEXT);
					,	Val(oField:_Decimals:TEXT);
					,	GETVALUE FwBuildFeature( STRUCT_FEATURE_VALID, oField:_Valid:TEXT);
					,	GETVALUE FwBuildFeature( STRUCT_FEATURE_WHEN, oField:_When:TEXT);
					,	GETVALUE &("{"+oField:_Values:aValues+"}");
					,	GETVALUE Left(oField:_Required:TEXT, 1) $ "TVSYtvsy" DEFAULT .F.;
					,	GETVALUE FWBuildFeature( STRUCT_FEATURE_INIPAD, oField:_Default:TEXT);
					,	lIsKey;
					,	lNoUpd;
					,	GETVALUE Left(oField:_Virtual:TEXT, 1) $ "TVSYtvsy" DEFAULT .T.;
					)

	If aStru != nil
		aAdd(aStru, {GETVALUE oField:_ID:TEXT, oField:_Type:_TEXT, Val(oField:_Length:TEXT), Val(oField:_Decimals:TEXT) })
	EndIf
Next

Return oStru

/*/{Protheus} XMLViwStru

Função criada para carregar uma estrutura de visualização para MVC a partir de um XML

@author thiago.santos
@since 27/08/2013
@version 1.0
		
@param oNode, objeto, Nó do XML onde se basear 
@param aStru, array, Parâmetro de saída para capturar a estrutura de tabela que reflita a estrutura de mvc montada 

@return objeto, Um objeto de estrutura para MVC

@todo Esta funçõa não está em uso e é um trabalho em desenvolvimento para futuras necessidades.

/*/
Static Function XMLViwStru(aNodes)
Local oStru := FWFormViewStruct():New()
Local nI
Local oField
Local lIsKey
Local lNoUpd

If ValType(aNodes) != "A"
	aNodes := { aNodes }
EndIf

For nI := 1 To Len(aNodes)
	oField := aNodes[nI]
	lIsKey := GETVALUE Left(oField:_IsKey:TEXT,1) $ "TVSYtvsy" DEFAULT .F.
	lNoUpd := lIsKey	//Posteriormente receberá nova regra

	oStru:AddField (	GETVALUE oField:_ID:TEXT;
					,	GETVALUE oField:_Order:TEXT DEFAULT Padl(nI, 3, "0");
					,	oField:_Title:TEXT;
					,	GETVALUE oField:_Description:_TEXT DEFAULT "";
					, 	GETVALUE { oField:_Help:TEXT } DEFAULT {""};
					,	GETVALUE oField:_Type:TEXT;
					,	GETVALUE oField:_Picture:TEXT DEFAULT "";
					,	nil; //bPictureVar: Verificar como formatar
					,	GETVALUE oField:_LookUp:TEXT DEFAULT "";
					,	GETVALUE Left(oField:_CanChange:TEXT, 1) $ "TVSYtvsy" DEFAULT .F.;
					,	GETVALUE oField:_Folder:TEXT;
					,	GETVALUE oField:_Group:TEXT;
					,	GETVALUE &("{"+oField:_Values:aValues+"}");
					,	nil;
					,	GETVALUE Left(oField:_Virtual:TEXT, 1) $ "TVSYtvsy" DEFAULT .T.;
					,	nil; //cPictureVar: Verificar como formatar
					)
Next

Return oStru

	
/*/{Protheus.doc} XmlFillTab
	Preenche uma tabela a partir de um xml
@author thiago.santos
@since 27/08/2013
@version 1.0
		
@param cTab, character, Alias da tabela
@param aNodes, array, Array com nós do xml que deverão ser percorridos. Estes nós deverão ter tags com o mesmo nome que os campos solicitados
@param aStru, array, Lista de campos solicitados. Cada elemento deve ser do formato { campo, tipo }.
@param bInsere, codeblock, Bloco de código que determinará se deverá incluir (retorno .T.) ou alterar (.F.). Padrão sempre retornar .T. 

/*/
Function XmlFillTab(cTab, aNodes, aStru, bInsere)
Local nI
Local nJ
Local uValue

Private aNode
Default bInsere := {|| .T. }

If ValType(aNodes) != "A"
	aNodes := { aNodes }
EndIf

For nI := 1 To Len(aNodes)
	aNode := aNodes[nI]
	RecLock(cTab, Eval(bInsere))
	For nJ := 1 To Len(aStru)
		uValue := "aNode:_"+aStru[nJ][1]+":TEXT"
		uValue := &uValue
		If uValue != nil
			Do Case
				Case aStru[nI][2] = "L"
					uValue := Left(uValue, 1) $ "TVSYtvsy"
				Case aStru[nI][2] = "D"
					uValue := StoD(uValue)
				Case aStru[nI][2] = "N"
					uValue := Val(uValue)
			EndCase
			(cTab)->(&(aStru[nJ][1]) := uValue)
		EndIf
	Next
	MsUnLock()
Next

Return

/*/{Protheus} GetValProt

Executa um bloco de código e retorna seu valor. Caso o bloco seja inválido, retorna um valor default

@author thiago.santos
@since 27/08/2013
@version 1.0
		
@param bBlock, codeblock, Bloco de código a avaliar 
@param uDefault, undefined, Valor default a retornar, caso a expressão não seja válida 

@return undefined, resultado da análise

@todo Esta funçõa não está em uso e é um trabalho em desenvolvimento para futuras necessidades.

/*/
Static Function GetValProt(bBlock, uDefault)
Local cType      := ""
Local uRet       := uDefault
Local bError := ErrorBlock( { |oError| .F. } )

BEGIN SEQUENCE
	uRet := Eval(bBlock)
END
ErrorBlock(bError)
Return uRet