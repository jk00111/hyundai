package iit.hdLims.sm.service.impl;

import java.util.List;

import iit.hdLims.cm.vo.MenuVO;
import iit.hdLims.sm.dao.Sm02DAO;
import iit.hdLims.sm.service.Sm02Service;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Sm02ServiceImpl extends EgovAbstractServiceImpl implements Sm02Service {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Sm02DAO sm02DAO;

	@Override
	public List<MenuVO> selectMenuList(EgovMap egovMap) throws Exception {
		return sm02DAO.selectMenuList(egovMap);
	}

	@Override
	public int menuSave(EgovMap map) {
		return sm02DAO.menuSave(map);
	}
}
