package iit.hdwp.sm.service.impl;

import iit.hdwp.sm.dao.Sm01DAO;
import iit.hdwp.sm.service.Sm01Service;
import iit.hdwp.sm.vo.MenuVO;

import java.util.List;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Sm01ServiceImpl extends EgovAbstractServiceImpl implements Sm01Service {
	 private static final Logger LOGGER = LoggerFactory.getLogger(Sm01ServiceImpl.class);

	    @Autowired
	    private Sm01DAO sm01dao;

		@Override
		public List<MenuVO> selectMenuList(EgovMap map){
			return sm01dao.selectMenuList(map);
		}

		@Override
		public int menuSave(EgovMap map) {
			return sm01dao.menuSave(map);
		}
}
