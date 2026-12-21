package iit.hdLims.sl.service;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;

public interface Sl01Service {

	public List<EgovMap> selectListKdPrdlstCl(EgovMap egovMap) throws Exception;

	public void savePrdlst(EgovMap egovMap) throws Exception;

}
