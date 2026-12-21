package iit.hdLims.sm.controller;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import iit.hdLims.sm.service.Sm07Service;
import iit.hdLims.sm.vo.Sm07VO;
import iit.hdLims.util.CommonUtil;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.rte.psl.dataaccess.util.EgovMap;

@Controller
public class Sm07Controller {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Sm07Service sm07Service;
	
	/**
	 * 업체관리 화면 이동
	 * @return "/sm/sm07"
	 * @exception Exception
	 */
    @RequestMapping(value="sm/sm0701M.lims")
    public String sm07() throws Exception {
        return "/sm/sm0701M";
    }
    
    /**
	 * 업체 저장
	 *
	 * @param Sm07VO
	 * @return List<Sm07VO>
	 * @throws Exception
	 * @retrun List<Sm07VO>
	 */
	@RequestMapping("sm/entpSave.lims")
	@ResponseBody
	public int entpSave(HttpServletRequest request, Sm07VO sm07VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(sm07VO);
		return sm07Service.entpSave(egovMap);
	}
	
	 /**
		 * 업체 조회
		 *
		 * @param Sm07VO
		 * @return List<Sm07VO>
		 * @throws Exception
		 * @retrun List<Sm07VO>
		 */
		@RequestMapping("sm/entpSelect.lims")
		@ResponseBody
		public List<Sm07VO> entpSelect(HttpServletRequest request, Sm07VO sm07VO) throws Exception {
	
			EgovMap egovMap = CommonUtil.voToEgovMap(sm07VO);
			return sm07Service.entpSelect(egovMap);
		}
}
