package iit.hdwp.in.service;

import iit.hdwp.in.vo.In08VO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;

public interface In08Service {
	/*관리지침 메뉴 새로 생성 211124*/
	public List<In08VO> selectGudlList(EgovMap map) throws Exception;

	public int gudlSave(EgovMap map) throws Exception;

	public In08VO selectGudl(EgovMap egovMap) throws Exception;

	public int gudlDelete(EgovMap map) throws Exception;
}
