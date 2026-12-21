package iit.hdLims.cm.service;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;

public interface Cm12Service {

	public List<EgovMap> selectListKaPrdlstSe(EgovMap map) throws Exception;

	public List<EgovMap> selectListKdPrdlstSe(EgovMap map) throws Exception;

	public List<EgovMap> selectListKaPrdlstItm(EgovMap param) throws Exception;

	public List<EgovMap> selectListKdPrdlstItm(EgovMap param) throws Exception;

}
