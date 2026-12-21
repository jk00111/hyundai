package iit.hdLims.rs.service.impl;

import java.util.Iterator;
import java.util.List;

import iit.hdLims.rs.dao.Rs04DAO;
import iit.hdLims.rs.service.Rs04Service;
import iit.hdLims.rs.vo.Rs01VO;

import org.apache.commons.jexl2.UnifiedJEXL.Exception;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Rs04ServiceImpl extends EgovAbstractServiceImpl implements Rs04Service {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Rs04DAO rs04DAO;

	@Override
	public List<Rs01VO> selectRs0401MleftLst(EgovMap map) throws Exception {
		return rs04DAO.selectRs0401MleftLst(map);
	}

	@Override
	public List<EgovMap> selectRs0401MRightLst(EgovMap map) throws Exception {
		List<EgovMap> calLst = rs04DAO.selectCalendarLst(map);
		List<EgovMap> pasgLst = rs04DAO.selectStrinPasgMonthLst(map);
		for(EgovMap em : calLst) {
			if(em.get("ordr").toString().equals("2")) {
				@SuppressWarnings("unchecked")
				Iterator<String> keys = em.keySet().iterator();
				while(keys.hasNext()) {
					String key = keys.next();
					if(em.get(key) == null || key.equals("uWeek") || key.equals("ordr"))
						continue;

					String emDay = em.get(key).toString();
					String pasgNo = "";
					for(EgovMap pm : pasgLst) {
						if(emDay.equals(pm.get("day").toString())) {
							if(!pasgNo.equals(""))
								pasgNo += "\r\n";
							pasgNo += pm.get("pasgNo").toString();
						}
					}
					em.put(key, pasgNo);
				}
			}
		}
		return calLst;
	}
}
