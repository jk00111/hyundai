package iit.hdLims.im.service;

import iit.hdLims.im.vo.Im01VO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;

public interface Im05Service {

	public List<Im01VO> chckApprSelect(EgovMap egovMap) throws Exception;
	
	public int skilChckApprSave(EgovMap map)throws Exception;
}
