package iit.hdLims.cm.service;

import iit.hdLims.cm.vo.Cm04VO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;

public interface Cm04Service {
	
	public List<Cm04VO> selectDeptUser(EgovMap egovMap) throws Exception;
	

}
