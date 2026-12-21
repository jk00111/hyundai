package iit.hdLims.rs.controller;

import java.util.List;

import iit.hdLims.rs.service.Rs10Service;
import iit.hdLims.rs.vo.Rs10VO;
import iit.hdLims.util.CommonUtil;

import org.apache.commons.jexl2.UnifiedJEXL.Exception;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.rte.psl.dataaccess.util.EgovMap;

@Controller
public class Rs10Controller {
	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Rs10Service rs10Service;

	/**
	 * 표준품 관리 화면 이동
	 * @return "/rs/rs1001M"
	 * @exception Exception
	 */
    @RequestMapping("rs/rs1001M.lims")
    public String rs1001M(Model model, Rs10VO rs10VO) throws Exception {
    	model.addAttribute("rs10VO", rs10VO);
        return "/rs/rs1001M";
    }
    /**
	 * 표준품그룹1조회
	 * @return List<Rs10VO>
	 * @exception Exception
	 */
    @RequestMapping("rs/selectRsRfsdGrup1Lst.lims")
    @ResponseBody
    public List<Rs10VO> selectRsRfsdGrup1Lst(Model model, Rs10VO rs10VO) throws Exception {
    	EgovMap map = CommonUtil.voToEgovMap(rs10VO);
        return rs10Service.selectRsRfsdGrup1Lst(map);
    }
    /**
	 * 표준품그룹1저장
	 * @return int
	 * @exception Exception
	 */
    @RequestMapping(value="rs/saveRsRfsdGrup1Lst.lims", method=RequestMethod.POST)
    @ResponseBody
    public int saveRsRfsdGrup1Lst(Model model, @RequestBody Rs10VO rs10VO) throws Exception {
    	EgovMap map = CommonUtil.voToEgovMap(rs10VO);
        return rs10Service.saveRsRfsdGrup1Lst(map);
    }
    /**
	 * 표준품그룹2조회
	 * @return List<Rs10VO>
	 * @exception Exception
	 */
    @RequestMapping(value="rs/selectRsRfsdGrup2Lst.lims", method=RequestMethod.POST)
    @ResponseBody
    public List<Rs10VO> selectRsRfsdGrup2Lst(Model model, @RequestBody Rs10VO rs10VO) throws Exception {
    	EgovMap map = CommonUtil.voToEgovMap(rs10VO);
        return rs10Service.selectRsRfsdGrup2Lst(map);
    }
    /**
	 * 표준품 단품명 조회
	 * @return List<Rs10VO>
	 * @exception Exception
	 */
    @RequestMapping(value="rs/selectRsRfsdLst.lims", method=RequestMethod.POST)
    @ResponseBody
    public List<Rs10VO> selectRsRfsdLst(Model model, @RequestBody Rs10VO rs10VO) throws Exception {
    	EgovMap map = CommonUtil.voToEgovMap(rs10VO);
        return rs10Service.selectRsRfsdLst(map);
    }
    /**
	 * 표준품그룹2저장
	 * @return int
	 * @exception Exception
	 */
    @RequestMapping(value="rs/saveRsRfsdGrup2Lst.lims", method=RequestMethod.POST)
    @ResponseBody
    public int saveRsRfsdGrup2Lst(Model model, @RequestBody Rs10VO rs10VO) throws Exception {
    	EgovMap map = CommonUtil.voToEgovMap(rs10VO);
        return rs10Service.saveRsRfsdGrup2Lst(map);
    }
    /**
	 * 발주단품목록
	 * @return List<Rs10VO>
	 * @exception Exception
	 */
    @RequestMapping(value="rs/selectOmMtlrMstLst.lims", method=RequestMethod.POST)
    @ResponseBody
    public List<Rs10VO> selectOmMtlrMstLst(Model model, @RequestBody Rs10VO rs10VO) throws Exception {
    	EgovMap map = CommonUtil.voToEgovMap(rs10VO);
        return rs10Service.selectOmMtlrMstLst(map);
    }
    /**
	 * 발주단품저장
	 * @return int
	 * @exception Exception
	 */
    @RequestMapping(value="rs/rsRfsdLstSave.lims", method=RequestMethod.POST)
    @ResponseBody
    public int rsRfsdLstSave(Model model, @RequestBody Rs10VO rs10VO) throws Exception {
    	EgovMap map = CommonUtil.voToEgovMap(rs10VO);
        return rs10Service.rsRfsdLstSave(map);
    }
}
