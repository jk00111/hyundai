package iit.hdwp.in.service.impl;

import iit.hdwp.cm.dao.Cm06DAO;
import iit.hdwp.cm.dao.Cm07DAO;
import iit.hdwp.in.dao.In0102DAO;
import iit.hdwp.in.service.In0102Service;
import iit.hdwp.in.vo.In0102VO;

import java.util.List;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class In0102ServiceImpl extends EgovAbstractServiceImpl implements In0102Service {

	 private static final Logger LOGGER = LoggerFactory.getLogger(In0102ServiceImpl.class);

	    @Autowired
	    private In0102DAO In01mdao;
	    @Autowired
		private Cm06DAO cm06DAO;
	    @Autowired
		 private Cm07DAO cm07DAO;
		@Override
		public List<In0102VO> selectIssueList(EgovMap map) {
			return In01mdao.selectIssueList(map);
		}

		@Override
		public int issueSave(EgovMap map) {
			//SMS 전송 저장
			try{
				map.put("smsId", cm06DAO.smsInfoSave(map));
				//alert Id 저장
				map.put("alertId", cm07DAO.alertInfoSave(map));
				In01mdao.issueSave(map);
				EgovMap returnMap = new EgovMap();
				returnMap.put("alertId", map.get("alertId"));
			}catch(Exception e){
				System.out.println(e.getMessage());
			}

			return 1;
		}

		@Override
		public In0102VO selectIssue(EgovMap egovMap) throws Exception {
			return In01mdao.selectIssue(egovMap);
		}

		@Override
		public int issueDelete(EgovMap map) throws Exception {
			//알림
			cm07DAO.alertInfoAllDelete(map);
			//SMS
			cm06DAO.smsInfoAllDelete(map);
			return In01mdao.issueDelete(map);
		}

}
