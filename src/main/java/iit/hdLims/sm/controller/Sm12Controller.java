package iit.hdLims.sm.controller;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import iit.hdLims.mn.vo.UserInfoVO;
import iit.hdLims.sm.service.Sm12Service;
import iit.hdLims.sm.vo.Sm12VO;
import iit.hdLims.util.CommonUtil;
import iit.hdLims.util.SessionCheck;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.rte.psl.dataaccess.util.EgovMap;

@Controller
public class Sm12Controller {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Sm12Service sm12Service;

   @RequestMapping(value="sm/sm1201M.lims")
    public String sm12() throws Exception {
        return "/sm/sm1201M";
    }

   /**
    * 조회
    */
	@RequestMapping("sm/selectListAudittrail.lims")
	@ResponseBody
	public List<Sm12VO> selectListAudittrail(HttpServletRequest request, Sm12VO sm12VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(sm12VO);
		return sm12Service.selectListAudittrail(egovMap);
	}

   /**
    * 저장
    */
	@RequestMapping("sm/auditTrail.lims")
	@ResponseBody
	public int auditTrail(HttpServletRequest request, Sm12VO sm12VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(sm12VO);
		UserInfoVO session = SessionCheck.getSession(request);
		egovMap.put("sessionId", session.getUserId());
		egovMap.put("userIp", session.getUserIp());
		return sm12Service.auditTrail(egovMap);
	}
}

