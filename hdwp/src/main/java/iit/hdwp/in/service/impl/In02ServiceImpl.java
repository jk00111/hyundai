package iit.hdwp.in.service.impl;

import java.util.List;

import iit.hdwp.cm.dao.Cm06DAO;
import iit.hdwp.cm.dao.Cm07DAO;
import iit.hdwp.in.dao.In02DAO;
import iit.hdwp.in.service.In02Service;
import iit.hdwp.in.vo.In02VO;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class In02ServiceImpl extends EgovAbstractServiceImpl implements In02Service {

		@Autowired
	    private In02DAO In02dao;
	    @Autowired
		private Cm06DAO cm06DAO;
	    @Autowired
		private Cm07DAO cm07DAO;

	 	@Override
		public List<In02VO> selectLawordList(EgovMap map) {
			return In02dao.selectLawordList(map);
		}

		@Override
		public int lawordSave(EgovMap map) {
			System.out.println(map);
			//SMS 전송 저장
			try{
				//alert Id 저장
				map.put("alertId", cm07DAO.alertInfoSave(map));
				map.put("smsId", cm06DAO.smsInfoSave(map));

				In02dao.lawordSave(map);
				EgovMap returnMap = new EgovMap();
				returnMap.put("alertId", map.get("alertId"));
			}catch(Exception e){
				System.out.println(e.getMessage());
			}

			return 1;
		}

		@Override
		public int lawordSaveTemp(EgovMap map) {
			System.out.println(map);
			//SMS 전송 저장
			try{
				//alert Id 저장
		//		map.put("alertId", cm07DAO.alertInfoSave(map));
		//		map.put("smsId", cm06DAO.smsInfoSave(map));

				In02dao.lawordSaveTemp(map);
				EgovMap returnMap = new EgovMap();
		//		returnMap.put("alertId", map.get("alertId"));
			}catch(Exception e){
				System.out.println(e.getMessage());
			}

			return 1;
		}

		@Override
		public In02VO selectLawordDtl(EgovMap egovMap) throws Exception {
			return In02dao.selectLawordDtl(egovMap);
		}

		@Override
		public int lawordDelete(EgovMap map) throws Exception {
			//알림
			cm07DAO.alertInfoAllDelete(map);
			//SMS
			cm06DAO.smsInfoAllDelete(map);
			return In02dao.lawordDelete(map);
		}
}
