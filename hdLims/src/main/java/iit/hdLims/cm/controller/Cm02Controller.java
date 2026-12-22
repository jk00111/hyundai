package iit.hdLims.cm.controller;

import iit.hdLims.cm.service.Cm02Service;
import iit.hdLims.cm.vo.Editor;
import iit.hdLims.util.CommonUtil;
import iit.hdLims.util.JsonView;
import iit.hdLims.util.egov.EgovBasicLogger;
import iit.hdLims.util.egov.EgovProperties;
import iit.hdLims.util.egov.EgovResourceCloseHelper;
import iit.hdLims.util.egov.EgovWebUtil;
import iit.hdLims.util.egov.file.EgovFormBasedFileUtil;
import iit.hdLims.util.egov.file.EgovFormBasedFileVO;

import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.net.URLEncoder;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.UUID;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.commons.codec.binary.Base64;
import org.apache.commons.io.FilenameUtils;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.apache.poi.util.IOUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.util.FileCopyUtils;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.multipart.MultipartHttpServletRequest;
import org.springframework.web.servlet.ModelAndView;

import egovframework.rte.psl.dataaccess.util.EgovMap;

/**
 * 파일관리
 * */
@Controller
public class Cm02Controller {

	private static final Logger log = LogManager.getLogger();

	@Autowired
    private Cm02Service cm02Service;

	/**
	 * 파일관리 팝업 페이지
	 *
	 * @return String
	 * @throws Exception
	 */
	@RequestMapping("/fileUpload.lims")
	@ResponseBody
	public EgovFormBasedFileVO fileUpload(MultipartHttpServletRequest request, Model model, @RequestParam HashMap<String, Object> param) {
		EgovFormBasedFileVO fileVo = new EgovFormBasedFileVO();
		try {
			fileVo = cm02Service.fileUpload(request, param);
		} catch (Exception e) {
			e.printStackTrace();
		}

		return fileVo;
	}

	/**
	 * 파일관리 파일리스트조회
	 *
	 * @return String
	 * @throws Exception
	 */
	@RequestMapping("/selectFileList.lims")
	@ResponseBody
	public List<EgovFormBasedFileVO> selectFileList(HttpServletRequest request, Model model,@RequestParam HashMap<String, Object> param) {
		List<EgovFormBasedFileVO> fileList = new ArrayList<EgovFormBasedFileVO>();
		try {
			EgovMap map = new EgovMap();
			map.putAll(param);
			fileList = cm02Service.selectFileList(map);
		} catch (Throwable e) {
			e.printStackTrace();
		}
		return fileList;
	}

	/**
	 * 파일키 채번
	 *
	 * @return String
	 * @throws Exception
	 */
	@RequestMapping("/selectFileKey.lims")
	@ResponseBody
	public String selectFileKey(HttpServletRequest request, @RequestParam HashMap<String, Object> param) throws Exception {
		EgovMap map = new EgovMap();
		map.putAll(param);
		String fileKey = cm02Service.selectFileKey(map);
		return fileKey;
	}


	/**
	 * 파일관리 파일삭제(플레그만 처리)
	 *
	 * @return String
	 * @throws Exception
	 */
	@RequestMapping("/deleteFile.lims")
	public ModelAndView deleteFile(HttpServletRequest request, Model model, EgovFormBasedFileVO fileVO) {
		try {
			EgovMap egovMap = CommonUtil.voToEgovMap(fileVO);
			cm02Service.deleteFile(egovMap);
		} catch (Throwable e) {
			e.printStackTrace();
		}
		return new ModelAndView(new JsonView());
	}

	/**
	 * 파일관리 다운로드
	 *
	 * @throws Exception
	 */
	@RequestMapping("/downLoadFile.lims")
	public void fileDownLoad(HttpServletRequest request, HttpServletResponse response, Model model, EgovFormBasedFileVO fileVO) throws Exception{
		if(fileVO != null){
			//String propertyId  = ("LM01".equals(fileVO.getFileSe()))?"Globals.fileStorePathLabel":"Globals.fileStorePath";
			//220412 포탈 분석의뢰 -> 의뢰확정으로 림스로 넘긴 건 시료 첨부파일 다운안되는 에러 수정
			String propertyId = "";
			if("LM01".equals(fileVO.getFileSe()) || "RA02".equals(fileVO.getFileSe())){
				propertyId = "Globals.fileStorePathLabel";
			}else{
				propertyId = "Globals.fileStorePath";
			}
			String stordFilePath = EgovProperties.getProperty(propertyId);
			String fileFullPath = "";
			if(fileVO.getFileMask() != null){
				fileFullPath= stordFilePath+fileVO.getFileMask();
			}else{

				EgovMap map = CommonUtil.voToEgovMap(fileVO);
				EgovFormBasedFileVO serverFile = cm02Service.selectFile(map);
				fileFullPath = (stordFilePath+serverFile.getFileMask());
				fileVO.setFileNm(serverFile.getFileNm());
			}
			File uFile = new File(EgovWebUtil.filePathBlackList(fileFullPath));
			boolean fileCheck = true;
			if (!uFile.exists()) {
				fileCheck = false;
			}

			if (!uFile.isFile()) {
				fileCheck = false;
			}

			long fSize = uFile.length();
			String mimetype = "application/octet-stream";
			response.setContentType(mimetype);

			if(fileCheck && fSize > 0){
				setDisposition(fileVO.getFileNm(), request, response);
				BufferedInputStream in = null;
				BufferedOutputStream out = null;

				try {
					in = new BufferedInputStream(new FileInputStream(uFile));
					out = new BufferedOutputStream(response.getOutputStream());

					FileCopyUtils.copy(in, out);
					out.flush();
				} catch (IOException ex) {
					// 다음 Exception 무시 처리
					// Connection reset by peer: socket write error
					EgovBasicLogger.ignore("IO Exception", ex);
				} finally {
					EgovResourceCloseHelper.close(in, out);
				}

			}else{
				setDisposition("empty.txt", request, response);
			}

		}
	}


	/**
	 * Disposition 지정하기.
	 *
	 * @param filename
	 * @param request
	 * @param response
	 * @throws Exception
	 */
	private void setDisposition(String filename, HttpServletRequest request, HttpServletResponse response) throws Exception {
		String browser = getBrowser(request);

		String dispositionPrefix = "attachment; filename=";
		String encodedFilename = null;

		if (browser.equals("MSIE")) {
			encodedFilename = URLEncoder.encode(filename, "UTF-8").replaceAll("\\+", "%20");
		} else if (browser.equals("Trident")) { // IE11 문자열 깨짐 방지
			encodedFilename = URLEncoder.encode(filename, "UTF-8").replaceAll("\\+", "%20");
		} else if (browser.equals("Firefox")) {
			encodedFilename = "\"" + new String(filename.getBytes("UTF-8"), "8859_1") + "\"";
		} else if (browser.equals("Opera")) {
			encodedFilename = "\"" + new String(filename.getBytes("UTF-8"), "8859_1") + "\"";
		} else if (browser.equals("Chrome")) {
			StringBuffer sb = new StringBuffer();
			for (int i = 0; i < filename.length(); i++) {
				char c = filename.charAt(i);
				if (c > '~') {
					sb.append(URLEncoder.encode("" + c, "UTF-8"));
				} else {
					sb.append(c);
				}
			}
			encodedFilename = sb.toString();
		} else {
			throw new IOException("Not supported browser");
		}
		response.setHeader("Content-Disposition", dispositionPrefix + encodedFilename);

		if ("Opera".equals(browser)) {
			response.setContentType("application/octet-stream;charset=UTF-8");
		}
	}

	/**
	 * 브라우저 구분 얻기.
	 *
	 * @param request
	 * @return
	 */
	private String getBrowser(HttpServletRequest request) {
		String header = request.getHeader("User-Agent");
		if (header.indexOf("MSIE") > -1) {
			return "MSIE";
		} else if (header.indexOf("Trident") > -1) { // IE11 문자열 깨짐 방지
			return "Trident";
		} else if (header.indexOf("Chrome") > -1) {
			return "Chrome";
		} else if (header.indexOf("Opera") > -1) {
			return "Opera";
		}
		return "Firefox";
	}

	@RequestMapping("/fileBas64.lims")
	public String fileBas64(HttpServletRequest request, HttpServletResponse response, Editor editor){
		String return1=request.getParameter("callback");
		String return2="?callback_func=" + request.getParameter("callback_func");
		String return3="";
		String name = "";
		try {
			if(editor.getFiledata() != null && editor.getFiledata().getOriginalFilename() != null && !editor.getFiledata().getOriginalFilename().equals("")) {
				// 기존 상단 코드를 막고 하단코드를 이용
				name = editor.getFiledata().getOriginalFilename().substring(editor.getFiledata().getOriginalFilename().lastIndexOf(File.separator)+1);
				String filename_ext = name.substring(name.lastIndexOf(".")+1);
				filename_ext = filename_ext.toLowerCase();
				String[] allow_file = {"jpg","png","bmp","gif"};
				int cnt = 0;
				for(int i=0; i<allow_file.length; i++) {
					if(filename_ext.equals(allow_file[i])){
						cnt++;
			   			}
			   	}
			   	if(cnt == 0) {
			   		return3 = "&errstr="+name;
			   	} else {
			   		InputStream is = editor.getFiledata().getInputStream();

			   		byte b[] = IOUtils.toByteArray(is);
			   		String base64DataString = Base64.encodeBase64String(b);
			   		String fileUrl = "data:image/"+filename_ext+";base64,"+base64DataString;
		    		return3 += "&bNewLine=true";
		    		return3 += "&sFileName="+ name;
		    		return3 += "&sFileURL="+fileUrl;
		    		//return3 += "&sFileURL=/resources/editor/upload/"+realFileNm;
			   	}
			}else {
				return3 += "&errstr=error";
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return "redirect:"+return1+return2+return3;
	}

	@RequestMapping("/file_uploader.lims")
	public String file_uploader(HttpServletRequest request, HttpServletResponse response, Editor editor){
		String return1=request.getParameter("callback");
		String return2="?callback_func=" + request.getParameter("callback_func");
		String return3="";
		String name = "";
		try {
			if(editor.getFiledata() != null && editor.getFiledata().getOriginalFilename() != null && !editor.getFiledata().getOriginalFilename().equals("")) {
				// 기존 상단 코드를 막고 하단코드를 이용
				name = editor.getFiledata().getOriginalFilename().substring(editor.getFiledata().getOriginalFilename().lastIndexOf(File.separator)+1);
				String filename_ext = name.substring(name.lastIndexOf(".")+1);
				filename_ext = filename_ext.toLowerCase();
				String[] allow_file = {"jpg","png","bmp","gif"};
				int cnt = 0;
				for(int i=0; i<allow_file.length; i++) {
					if(filename_ext.equals(allow_file[i])){
						cnt++;
			   			}
			   	}
			   	if(cnt == 0) {
			   		return3 = "&errstr="+name;
			   	} else {
			   		//파일 기본경로 request.getSession().getServletContext().getRealPath("/")
		    		String dftFilePath = EgovProperties.getProperty("Globals.fileStorePath");
			   		//String dftFilePath = request.getSession().getServletContext().getRealPath("/");
			   		//기본경로 + date
		    		//파일 기본경로 _ 상세경로
		    		String filePath = dftFilePath +"editorImg"+File.separator+EgovFormBasedFileUtil.getTodayString()+File.separator;
			   		//String filePath = dftFilePath + "resources"+ File.separator + "editor" + File.separator +"upload" + File.separator;
		    		File file = new File(filePath);
		    		if(!file.exists()) {
		    			file.mkdirs();
		    		}
		    		String realFileNm = "";
		    		SimpleDateFormat formatter = new SimpleDateFormat("yyyyMMddHHmmss");
					String today= formatter.format(new java.util.Date());
					realFileNm = today+UUID.randomUUID().toString() + name.substring(name.lastIndexOf("."));
					String rlFileNm = filePath + realFileNm;

					///////////////// 서버에 파일쓰기 /////////////////
					editor.getFiledata().transferTo(new File(rlFileNm));
					///////////////// 서버에 파일쓰기 /////////////////

		    		return3 += "&bNewLine=true";
		    		return3 += "&sFileName="+ name;
		    		//return3 += "&sFileURL=file://///"+filePath+realFileNm;
		    		return3 += "&sFileURL=/editorImgView.lims?fileMask="+rlFileNm;
			   	}
			}else {
				return3 += "&errstr=error";
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return "redirect:"+return1+return2+return3;
	}

	/**
     * 첨부된 이미지에 대한 미리보기 기능을 제공한다.(Editer)
     *
     * @param response
     * @throws Exception
     */
	@RequestMapping("/editorImgView.lims")
	public void getEditorImageInf(HttpServletResponse response, Model model, EgovFormBasedFileVO fileVO) throws Exception {
		/** 파일 조회 */
		EgovMap map = CommonUtil.voToEgovMap(fileVO);
		File file = null;
		FileInputStream fis = null;

		BufferedInputStream in = null;
		ByteArrayOutputStream bStream = null;

		try{
			file = new File(fileVO.getFileMask());
		    fis = new FileInputStream(file);

		    in = new BufferedInputStream(fis);
		    bStream = new ByteArrayOutputStream();

		    int imgByte;
		    while ((imgByte = in.read()) != -1) {
		    	bStream.write(imgByte);
		    }

			String type = "";


			if (fileVO.getFileMask() != null && !"".equals(fileVO.getFileMask())) {
				String fileExtsn = FilenameUtils.getExtension(fileVO.getFileMask());
			    if ("jpg".equals(fileExtsn)) {
				type = "image/jpeg";
			    } else {
			    	type = "image/" + fileExtsn.toLowerCase();
			    }
			    type = "image/" + fileExtsn.toLowerCase();

			} else {
				log.debug("Image fileType is null.");
			}

			response.setHeader("Content-Type", type);
			response.setContentLength(bStream.size());

			bStream.writeTo(response.getOutputStream());

			response.getOutputStream().flush();
			response.getOutputStream().close();
		}catch(Exception e){

		}finally {
			EgovResourceCloseHelper.close(bStream, in, fis);
		}
	}

	/**
     * 첨부된 이미지에 대한 미리보기 기능을 제공한다.
     *
     * @param response
     * @throws Exception
     */
	@RequestMapping("/imgView.lims")
	public void getImageInf(HttpServletResponse response, Model model, EgovFormBasedFileVO fileVO) throws Exception {
		/** 파일 조회 */
		EgovMap map = CommonUtil.voToEgovMap(fileVO);
		EgovFormBasedFileVO serverFile = cm02Service.selectFile(map);
		String propertyId  = ("LM01".equals(fileVO.getFileSe()))?"Globals.fileStorePathLabel":"Globals.fileStorePath";
		String stordFilePath = EgovProperties.getProperty(propertyId);

		File file = null;
		FileInputStream fis = null;

		BufferedInputStream in = null;
		ByteArrayOutputStream bStream = null;

		try{
			file = new File(stordFilePath+serverFile.getFileMask());
		    fis = new FileInputStream(file);

		    in = new BufferedInputStream(fis);
		    bStream = new ByteArrayOutputStream();

		    int imgByte;
		    while ((imgByte = in.read()) != -1) {
		    	bStream.write(imgByte);
		    }

			String type = "";


			if (serverFile.getFileNm() != null && !"".equals(serverFile.getFileNm())) {
				String fileExtsn = FilenameUtils.getExtension(serverFile.getFileNm());
			    if ("jpg".equals(fileExtsn)) {
				type = "image/jpeg";
			    } else {
			    	type = "image/" + fileExtsn.toLowerCase();
			    }
			    type = "image/" + fileExtsn.toLowerCase();

			} else {

				log.debug("Image fileType is null.");
			}

			response.setHeader("Content-Type", type);
			response.setContentLength(bStream.size());

			bStream.writeTo(response.getOutputStream());

			response.getOutputStream().flush();
			response.getOutputStream().close();
		}catch(Exception e){

		}finally {
			EgovResourceCloseHelper.close(bStream, in, fis);
		}

	}

	/**
	 * 엑셀
	 * @return "/cm/export"
	 * @exception Exception
	 */
    @RequestMapping(value="export.lims")
    public String excel() throws Exception {
    	return "/cm/export";
    }

    /**
	 * 서버접속 정보확인 l4
	 *
	 * @param
	 * @return ModelAndView
	 * @throws Exception
	 */
	@RequestMapping("/cm/ipCheck.lims")
	public String ipCheck(HttpServletRequest request, Model model) throws Exception{
		return "cm/ipCheck";
	}
	/**
	 * RDView(성적서)
	 *
	 * @param
	 * @return ModelAndView
	 * @throws Exception
	 */
	@RequestMapping("/cm/rdArView.lims")
	public String rdArView(HttpServletRequest request, Model model) throws Exception{
		Integer getReqNo = Integer.parseInt(request.getParameter("reqNo"));

		String reportNm = cm02Service.selectReportName(getReqNo);

		model.addAttribute("reqNo", getReqNo);
		model.addAttribute("reportNm", reportNm);
		return "cm/rdArView";
	}
	/**
	 * RDView(성적서)
	 *
	 * @param
	 * @return ModelAndView
	 * @throws Exception
	 */
	@RequestMapping("/cm/rdArPreView.lims")
	public String rdArPreView(HttpServletRequest request, Model model) throws Exception{
		Integer getReqNo = Integer.parseInt(request.getParameter("reqNo"));

		String reportNm = cm02Service.selectReportName(getReqNo);

		model.addAttribute("reqNo", getReqNo);
		model.addAttribute("reportNm", reportNm);
		return "cm/rdArPreView";
	}
	/**
	 * RDView(성적서) - 발주품
	 *
	 * @param
	 * @return ModelAndView
	 * @throws Exception
	 */
	@RequestMapping("/cm/rdOmView.lims")
	public String rdOmView(HttpServletRequest request, Model model) throws Exception{
		//Integer getMtlrseqCd = Integer.parseInt(request.getParameter("mtlrseqCd"));
		Long  getMtlrseqCd = Long.parseLong(request.getParameter("mtlrseqCd"));
		model.addAttribute("mtlrseqCd", getMtlrseqCd);
		model.addAttribute("reportNm", "om_mtlr.mrd");
		return "cm/rdOmView";
	}
	/**
	 * RDView(성적서) - 시료구분
	 *
	 * @param
	 * @return ModelAndView
	 * @throws Exception
	 */
	@RequestMapping("/cm/rdArSmpView.lims")
	public String rdArSmpView(HttpServletRequest request, Model model) throws Exception{
		model.addAttribute("reqNo", request.getParameter("reqNo"));
		model.addAttribute("smpNo", request.getParameter("smpNo"));
		model.addAttribute("printCnt", request.getParameter("printCnt"));
		model.addAttribute("reportNm", "ar_smp.mrd");
		return "cm/rdArSmpView";
	}
	/**
	 * RDView(성적서) - 견적서
	 *
	 * @param
	 * @return ModelAndView
	 * @throws Exception
	 */
	@RequestMapping("/cm/rdEstView.lims")
	public String rdEstView(HttpServletRequest request, Model model) throws Exception{
		model.addAttribute("estIdx", request.getParameter("estIdx"));
		model.addAttribute("reportNm", "rd_ar_est.mrd");
		return "cm/rdArEstView";
	}
	/**
	 * RDView(의뢰서) - 의뢰서
	 *
	 * @param
	 * @return ModelAndView
	 * @throws Exception
	 */
	@RequestMapping("/cm/rdReqView.lims")
	public String rdReqView(HttpServletRequest request, Model model) throws Exception{
		Integer getReqNo = Integer.parseInt(request.getParameter("reqNo"));
		model.addAttribute("reqNo", getReqNo);
		model.addAttribute("reportNm", "rd_req.mrd");
		return "cm/rdReqView";
	}
	/**
	 * RDView(화학물질 관리대장) - 화학물질 관리대장
	 *
	 * @param
	 * @return ModelAndView
	 * @throws Exception
	 */
	@RequestMapping("/cm/rdOmRgtView.lims")
	public String rdOmRgtView(HttpServletRequest request, Model model) throws Exception{
		Integer  getMtlrCd = Integer.parseInt(request.getParameter("mtlrCd"));
		model.addAttribute("mtlrCd", getMtlrCd);
		model.addAttribute("reportNm", "om_rgt.mrd");
		return "cm/rdOmRgtView";
	}
}
