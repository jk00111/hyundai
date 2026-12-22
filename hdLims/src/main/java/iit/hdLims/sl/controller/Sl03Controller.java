package iit.hdLims.sl.controller;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import iit.hdLims.sl.service.Sl03Service;
import iit.hdLims.sl.vo.Sl03VO;
import iit.hdLims.util.CommonUtil;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.rte.psl.dataaccess.util.EgovMap;

@Controller
public class Sl03Controller {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Sl03Service sl03Service;
	
	@RequestMapping("sl/sl0301M.lims")
    public String sl0301M() throws Exception {
        return "/sl/sl0301M";
    }
	
	 /**
	 * 시험 방법 저장
	 *
	 */
	@RequestMapping("sl/slTestMthSave.lims")
	@ResponseBody
	public int slTestMthSave(HttpServletRequest request, Sl03VO sl03VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(sl03VO);
		return sl03Service.slTestMthSave(egovMap);
	}
	
   /**
	 * 시험방법 조회
	 */
    @RequestMapping("sl/slTestMthSelect.lims")
	@ResponseBody
	public List<Sl03VO> slTestMthSelect(HttpServletRequest request, Sl03VO sl03VO) throws Exception {

		EgovMap egovMap = CommonUtil.voToEgovMap(sl03VO);
		return sl03Service.slTestMthSelect(egovMap);
	}
}
