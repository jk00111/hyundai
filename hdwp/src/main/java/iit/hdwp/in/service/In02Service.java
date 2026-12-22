package iit.hdwp.in.service;

import iit.hdwp.in.vo.In02VO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;


public interface In02Service {

	public List<In02VO> selectLawordList(EgovMap map);

	public int lawordSave(EgovMap map);

	public int lawordSaveTemp(EgovMap map);

	public In02VO selectLawordDtl(EgovMap egovMap) throws Exception;

	public int lawordDelete(EgovMap map) throws Exception;
}
