Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752588;
	b=sKjM19u4oPJxbzt8K/j+wLmJP7xN+fOCx5J+33MKkI2nUSw3wKE0giGlQBPLZoZmCIzn
	 pjr1tcKOeyXAjDTO6+SqjNnWO6B4ItRaFS88hM3aQOebEUOy3JaSpyDW1QpaIMWnPJT+h
	 b3m+6l98y2tuSV7/chVceR3kZmcerZeC6nI6Mui5hlwVqpyLC8CTBXU7IKbMcNi3xsRj8
	 d0u1OtARhQe68yXI9TEpikAV7hm37FHnwEXO8SBFc0+esl//FquDl3FYbQtqXydlTvTnN
	 sjoZneAUFOrOZPsrJSn8Iuh1orX4H2uN4WjrG4eqQ1tAfA4WmFCZd7p7viHg25a8Egw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=GyiqnA2Cfz337WRLyyw1e0UIn7B4MI9mdOvK+1w5r84=;
	b=CMEGVsr/ZN1VZh0Bsq+A8HXbbgkVO2onT6iSWF7MC//9PZ8SOdq3V+UKfpwIlNB6uyf1
	 9jO+02CF2U4G322LnSU9RhhCt1+asNJyXIHllHltTUbsfW6Qz7o2MDi/F35/L3BEVX+yP
	 3h3u+L+SjFNRAqgugz6PoXahOR74ZDJNDXySEaJww78QT7g2an3KqdSaCplGz2MVddwFp
	 qQvy+M/YohqxiSTOrMqcyqD+KwnVRsSP0FrGU6x39jQZqXeKdhL/I8h64ZVQoEGxRcmUz
	 6CZuBTb8PjXhamLrY+tSvqAEKHmrcNAEyTNezGcMZ4kwobk433AYsLxgImT6XfbGbNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GDjxZKO4;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2736560A2618
	for <io-uring@vger.kernel.org>; Tue,  8 Dec 2026 17:56:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2736560A2618
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GDjxZKO4
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-862df509ccbso70528a34.2
        for <io-uring@vger.kernel.org>; Tue, 08 Dec 2026 09:56:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796752586; x=1797357386; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GyiqnA2Cfz337WRLyyw1e0UIn7B4MI9mdOvK+1w5r84=;
        b=GDjxZKO4F6sTydtcf1KvWBky0ifGUMxP+hijv6yUvOSX9NSOw+tROTqPOsxAN99Kq8
         lVwkLPCxHcooDGxxC9ImAC0tRwSr+KFMYC5SB4YsmteAj8Hv6l7uk7YI15VcxlDLkiDb
         KBd5z5L7Zg+xdXQg/sLBp0kfeMPSnvWPgeyRa7eFiB24zyjYLHgxavBnZVDSIh8jBr6x
         cXJPAbe0aQCgx3iIG7SusPyQ2fcAEWJU5xo8h+MxJ9+u60WuUbhGIycLByTkehgA/0kO
         H36zdnkFR49Gvf4+4H2Q8GzvHEIbIe3AKpNzn1U88erBj+g1b6Vt2g3i5+M5MBLjIWz6
         sQ1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796752586; x=1797357386;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GyiqnA2Cfz337WRLyyw1e0UIn7B4MI9mdOvK+1w5r84=;
        b=DRnDi961LjHeLQwh+xHT3SJAQrYbX5HEAacKPWn3pj+dwBrW3yLW0ZmUhzmid4GolU
         7LRnSUtYs+8AdKnafvTFLgwZf/O8IyhZHCjcxZxB0xdjrKEa8wXFJi1BD1A7PPOXVmlK
         QZfEU3xKdlzY2rvmWVvQlcx8FujspcUyYrjFin8BjLExhy4mg+vwQ7qJQlUaEDaapM6M
         Tto36pS+HyCkIuykjiq7EEBh2I2nS7pdJ80dj4kgUR7s8bcCgePGha756H8apfnFnGpW
         kdPoqLr0CyDzLTAAcZWR4xpf+OXbduX96M98MPje8fTMr54YBHP8BHusiYfhs6ufILDj
         MyGw==
X-Forwarded-Encrypted: i=1; AL+hErG3yK5JSORnKwIi4tEA/OhXwaC6tlytRzhxlnjqp64VTaiGgY+4b7F5Zz5zGKs8D2FEobZGx5G1wQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9swmcjLTmYU23H0ZWOJJAMjEBlZkqjhSnIv33+IQE+MWyvlr4v
	by0BjDxgMKf9VzEtdWmDBpCx72EUJUuv94FsmbOBLZZLQdVqTkWXFxKI
X-Gm-Gg: AZFdTZdFr+vLWRaevCfaahLjHDEsnzIgogLCewlOT8SaNlJqSBMvul3WfUylrdsIa+l
	KNrihLQXqLbsyLVnAfGZTLumYuFS0LoRzAw4d8VUyogD0+uqIeKveGZQAc1h3N9ic47ABhaIA+r
	EhX9UFdG/s7aNVHSx8qY2adC5x7q5Gdp9xUNQyZnFfLZCO+tdrtPKdHeQplV4OVcEntu7aaRcLA
	OJrjsdFG1d1mU0CHkZHh4milxp+2DDAwexZMpJOfx6FIGfjk/NKO9eELAbo+HWdvqAS6ZeGS61+
	OMG74BnCjonuggIeiI0mF+LwfvwgjQ4V88y0LxTQuHdsLNe4ldEKrKfQCTYN+wklac3pZ9NKtIj
	ixzCR8hsDGYkljPQbR7fYhcC3crkjt3FKqsC3qdlwzcAbcITgIgH7zfmheQ9mRn9mN+oihhGrY0
	u2FpZPNeCYQszll1yV1ETr1BtSgRb7F4pf9a07Kmli2o2BVWMmPdDDK3OwCtUo/BKZhFSHroxLm
	Na3ArH6rDVpJy6TPJMcKh1iwwC4/BJfryINadpk7heERa2sEVoDv3uFYq3AWaNNYrK+CLzF/RNn
	qw5atvdRPoBKk187Dn+hcTc8kMUPDCQr2GYkrm3IHNT19z9pCIHcGJhVCw57EBznOM81z2254Dc
	ptR3I+l7AI8GOomj/NA844jj4aP+QAra852JoA8KNTpBpgVjdFqv/SbBCZGCoMb2bFhfmZT8zPQ
	WZeCGAktvBqnqwrP/A2iQ0ptwJtiTzaRdIu1MjpcUKftoXCbr/yKOP0hY=
X-Received: by 2002:a05:6830:3114:b0:862:9239:b5f4 with SMTP id 46e09a7af769-8643c40f8d0mr59915a34.28.1796752586175;
        Tue, 08 Dec 2026 09:56:26 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f835374esm13974647a34.25.2026.12.08.09.56.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:56:25 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 08 Dec 2026 10:56:12 -0700
Subject: [PATCH 6/7] tty: forward io_uring commands to drivers
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-submit-serial-framed-tx-v1-v1-6-07c7754dbdee@gmail.com>
References: <20261208-submit-serial-framed-tx-v1-v1-0-07c7754dbdee@gmail.com>
In-Reply-To: <20261208-submit-serial-framed-tx-v1-v1-0-07c7754dbdee@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-kernel@vger.kernel.org, 
 linux-arch@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-api@vger.kernel.org, io-uring@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

TTY file descriptors share the TTY core file operations, so a TTY driver
cannot expose an io_uring command directly.

Add an optional uring_cmd callback to tty_operations and forward
IORING_OP_URING_CMD requests through it.  Return EOPNOTSUPP when the
driver has no callback, and EIO after a hangup, as most ioctls on a
hung-up TTY do.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/tty_io.c       | 32 ++++++++++++++++++++++++++++++++
 include/linux/tty_driver.h | 13 +++++++++++++
 2 files changed, 45 insertions(+)

diff --git a/drivers/tty/tty_io.c b/drivers/tty/tty_io.c
index 43a0cd5734d4..f6fd6737bd92 100644
--- a/drivers/tty/tty_io.c
+++ b/drivers/tty/tty_io.c
@@ -90,6 +90,9 @@
 #include <linux/ppp-ioctl.h>
 #include <linux/proc_fs.h>
 #include <linux/init.h>
+#ifdef CONFIG_IO_URING
+#include <linux/io_uring/cmd.h>
+#endif
 #include <linux/module.h>
 #include <linux/device.h>
 #include <linux/wait.h>
@@ -443,6 +446,14 @@ static long hung_up_tty_compat_ioctl(struct file *file,
 	return cmd == TIOCSPGRP ? -ENOTTY : -EIO;
 }
 
+#ifdef CONFIG_IO_URING
+static int hung_up_tty_uring_cmd(struct io_uring_cmd *cmd,
+				 unsigned int issue_flags)
+{
+	return -EIO;
+}
+#endif
+
 static int hung_up_tty_fasync(int fd, struct file *file, int on)
 {
 	return -ENOTTY;
@@ -456,6 +467,21 @@ static void tty_show_fdinfo(struct seq_file *m, struct file *file)
 		tty->ops->show_fdinfo(tty, m);
 }
 
+#ifdef CONFIG_IO_URING
+static int tty_uring_cmd(struct io_uring_cmd *cmd, unsigned int issue_flags)
+{
+	struct file *file = cmd->file;
+	struct tty_struct *tty = file_tty(file);
+
+	if (tty_paranoia_check(tty, file_inode(file), "tty_uring_cmd"))
+		return -EINVAL;
+	if (!tty->ops->uring_cmd)
+		return -EOPNOTSUPP;
+
+	return tty->ops->uring_cmd(tty, cmd, issue_flags);
+}
+#endif
+
 static const struct file_operations tty_fops = {
 	.read_iter	= tty_read,
 	.write_iter	= tty_write,
@@ -464,6 +490,9 @@ static const struct file_operations tty_fops = {
 	.poll		= tty_poll,
 	.unlocked_ioctl	= tty_ioctl,
 	.compat_ioctl	= tty_compat_ioctl,
+#ifdef CONFIG_IO_URING
+	.uring_cmd	= tty_uring_cmd,
+#endif
 	.open		= tty_open,
 	.release	= tty_release,
 	.fasync		= tty_fasync,
@@ -489,6 +518,9 @@ static const struct file_operations hung_up_tty_fops = {
 	.poll		= hung_up_tty_poll,
 	.unlocked_ioctl	= hung_up_tty_ioctl,
 	.compat_ioctl	= hung_up_tty_compat_ioctl,
+#ifdef CONFIG_IO_URING
+	.uring_cmd	= hung_up_tty_uring_cmd,
+#endif
 	.release	= tty_release,
 	.fasync		= hung_up_tty_fasync,
 };
diff --git a/include/linux/tty_driver.h b/include/linux/tty_driver.h
index 26fd80dc39e2..6492b8aecd5a 100644
--- a/include/linux/tty_driver.h
+++ b/include/linux/tty_driver.h
@@ -238,6 +238,15 @@ enum tty_driver_subtype {
  *
  *	Optional.
  *
+ * @uring_cmd: ``int ()(struct tty_struct *tty, struct io_uring_cmd *cmd,
+ *			 unsigned int issue_flags)``
+ *
+ *	Handle an :c:macro:`IORING_OP_URING_CMD` submitted on a TTY file.
+ *	When %IO_URING_F_NONBLOCK is set, the callback must not sleep. Return
+ *	%-EAGAIN to have io_uring reissue the command from a blocking context.
+ *
+ *	Optional: called only if provided, otherwise %-EOPNOTSUPP is returned.
+ *
  * @set_termios: ``void ()(struct tty_struct *tty, const struct ktermios *old)``
  *
  *	This routine allows the @tty driver to be notified when device's
@@ -468,6 +477,10 @@ struct tty_operations {
 		    unsigned int cmd, unsigned long arg);
 	long (*compat_ioctl)(struct tty_struct *tty,
 			     unsigned int cmd, unsigned long arg);
+#ifdef CONFIG_IO_URING
+	int (*uring_cmd)(struct tty_struct *tty, struct io_uring_cmd *cmd,
+			 unsigned int issue_flags);
+#endif
 	void (*set_termios)(struct tty_struct *tty, const struct ktermios *old);
 	void (*throttle)(struct tty_struct * tty);
 	void (*unthrottle)(struct tty_struct * tty);

-- 
2.53.0

