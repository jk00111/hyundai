package iit.hdwp.in.service;

import iit.hdwp.in.vo.In03VO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;


public interface In03Service {

public List<In03VO> selectLawordDtaList(EgovMap map);

	public int lawordDtaSave(EgovMap map);

	public int lawordDtaDelete(EgovMap map);

	public In03VO selectLawordDta(EgovMap egovMap) throws Exception;
}
