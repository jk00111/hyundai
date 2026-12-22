package iit.hdwp.in.service;

import iit.hdwp.in.vo.In06VO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;

public interface In06Service {

	public List<In06VO> selectGudlList(EgovMap map) throws Exception;

	public int gudlSave(EgovMap map) throws Exception;

	public In06VO selectGudl(EgovMap egovMap) throws Exception;

	public int gudlDelete(EgovMap map) throws Exception;
}
