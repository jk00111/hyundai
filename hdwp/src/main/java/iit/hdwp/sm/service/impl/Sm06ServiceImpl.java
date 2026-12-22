package iit.hdwp.sm.service.impl;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import iit.hdwp.sm.dao.Sm06DAO;
import iit.hdwp.sm.service.Sm06Service;
import iit.hdwp.sm.vo.Sm06VO;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.web.context.request.RequestContextHolder;
import org.springframework.web.context.request.ServletRequestAttributes;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Sm06ServiceImpl extends EgovAbstractServiceImpl implements Sm06Service {

	@Autowired
	private Sm06DAO sm06DAO;

	@Override
	public int useLogSave(EgovMap map) throws Exception {
		int value = 0;
		String mn = sm06DAO.selectUseLogMenu(map);
		if(mn != null && !mn.equals("")) {
			map.put("menuNm", mn);
			value = sm06DAO.useLogSave(map);
		}
		return value;
	}

	@Override
	public List<Sm06VO> selectWpUseLog(EgovMap map) throws Exception {
		return sm06DAO.selectWpUseLog(map);
	}

}
