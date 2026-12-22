package iit.hdwp.sm.service;

import iit.hdwp.sm.vo.MenuVO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;

public interface Sm01Service {
	public List<MenuVO> selectMenuList(EgovMap map) throws Exception;

	public int menuSave(EgovMap map) throws Exception;
}
