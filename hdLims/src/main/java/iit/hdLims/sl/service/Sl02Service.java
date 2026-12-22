package iit.hdLims.sl.service;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;

public interface Sl02Service {

	public List<EgovMap> selectListKdSpec(EgovMap egovMap) throws Exception;

	public void saveKdSpecs(EgovMap egovMap) throws Exception;

	public void deleteKdSpecs(EgovMap egovMap) throws Exception;

}
